From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpm{,-unwrapped}: init at 2026.7
Date: Tue, 06 Oct 2026 23:05:12 +0000
Message-ID: <558921.c6027060918@nixpkgs.nixlore.dev>
In-Reply-To: <558921@nixpkgs.nixlore.dev>
References: <558921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558921#issuecomment-6027060918
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I dug a bit deeper into why the unwrapped binary can't run on Linux, and I think we can make `mpm` work natively and drop the FHS wrapper (and the `-unwrapped` split).

The Linux `mpm` is a Go launcher (built on MathWorks' `go-self-extracting-zip`) that unpacks an embedded ZIP to `$TMPDIR/mwse_*` and runs the real binaries from there (already noted in #356831, https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1852957148). We can do that extraction at build time instead: the payload is a plain ZIP (~11.5k files: `mpm`, ~300 bundled libs, resources), and afterwards `autoPatchelfHook` only needs `pam`, `zlib` and `libatomic`. Similar to what `mathematica` does with its installer.

```nix
nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
  autoPatchelfHook
  unzip
];

buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
  pam
  stdenv.cc.cc.lib # libatomic
  zlib
];

# Not shipped; only wanted by bin/glnxa64/builtinreg, which mpm doesn't run.
autoPatchelfIgnoreMissingDeps = [ "libmwmw_libtooling.so" ];

installPhase = ''
  runHook preInstall
''
+ (
  if stdenv.hostPlatform.isLinux then
    ''
      # The payload ZIP is followed by other data, so cut the file
      # after its end-of-central-directory record.
      eocd=$(LC_ALL=C grep -obUaP 'PK\x05\x06' "$src" | tail -n1 | cut -d: -f1)
      head -c $((eocd + 22)) "$src" > payload.zip
      mkdir -p $out/bin $out/libexec
      # exit 1 only warns about the launcher in front of the archive
      unzip -q payload.zip -d $out/libexec/mpm || [ $? -eq 1 ]
      ln -s $out/libexec/mpm/bin/glnxa64/mpm $out/bin/mpm
    ''
  else
    ''
      install -D "$src" $out/bin/mpm
    ''
)
+ ''
  runHook postInstall
'';

doInstallCheck = true;
```

There are no hard-coded offsets, so `update.sh` keeps working as is. I built it against both 2026.3 and 2026.7, and `versionCheckHook` passes in the sandbox on x86_64-linux for both. (2026.7.1 is out by now, btw.)

What I tested with R2026a:

| | `mpm download` | `mpm install` | installed MATLAB starts |
|---|---|---|---|
| patched `mpm` on NixOS | works | installs everything, then fails running the installed `bin/glnxa64/registerWithOS` | no, needs FHS |
| upstream binary on Ubuntu 24.04 | works | works | yes, up to the license check |
| patched `mpm` on Ubuntu 24.04 | works | works | yes |

So on NixOS the failure isn't `mpm` itself but the MATLAB it installs, which expects an FHS system. Wrapping `mpm` in an FHS env only gets `registerWithOS` through; the installed MATLAB still won't run. I think the FHS env belongs to a future `matlab` package (with MathWorks' dependency list: https://github.com/mathworks-ref-arch/container-images/blob/main/matlab-deps/r2026a/ubuntu24.04/base-dependencies.txt, and `mpm` inside it), and `mpm` itself can be a single native package. That also gives you a working `mpm download` for `fetchMpm`, without the read-only store issue from #356831.

What do you think?
