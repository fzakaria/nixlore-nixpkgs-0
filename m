From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 08 Sep 2026 23:10:44 +0000
Message-ID: <557896.rc3963072944@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3963072944
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
> @@ -0,0 +1,252 @@
> [...]
> +    ln -s ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.clang "clang")} "$out/bin/clang"
> +
> +    # Swift has a separate resource root from Clang, but locates the Clang resource root via subdir or symlink.
> +    #
> +    # NOTE: We don’t symlink directly here, because that’d add a run-time dep on the full Clang compiler to every
> +    # Swift executable. We instead symlink compiler-rt and copy the headers from Clang to keep the closure size down.
> +    mkdir -p "$out/lib/swift/clang"
> +    ln -s ${lib.escapeShellArg (lib.getBin llvmPackages.compiler-rt)}/resource-root/{lib,share} "$out/lib/swift/clang/"

These are actually broken links on Darwin. Which breaks compiler-rt features like sanitizers.

```nix
let
  pkgs = import /Users/ihrachyshka/src/nixpkgs/swift { };
in
pkgs.runCommand "swift-compiler-rt-repro"
  {
    nativeBuildInputs = [ pkgs.swiftPackages.swift ];
  }
  ''
    mkdir -p "$TMPDIR/module-cache"
    printf '%s\n' 'print("hello")' > main.swift

    swiftc \
      -module-cache-path "$TMPDIR/module-cache" \
      -sanitize=address \
      -c main.swift \
      -o "$out"
  ''
```

```
>  nix-build /tmp/swift-compiler-rt-repro.nix
building '/nix/store/xmxzrbr02kd04qfknd8f4mh3vf5yw6rk-swift-compiler-rt-repro.drv'...
error: unsupported option '-sanitize=address' for target 'arm64-apple-macosx27.0.0'
error: build of '/nix/store/xmxzrbr02kd04qfknd8f4mh3vf5yw6rk-swift-compiler-rt-repro.drv' on 'ssh-ng://ihrachyshka@mmini' failed: Cannot build '/nix/store/xmxzrbr02kd04qfknd8f4mh3vf5yw6rk-swift-compiler-rt-repro.drv'.
       Reason: builder failed with exit code 1.
```

(Also note the target, see my other comment.)

---

Should this package rely on `no-broken-symlinks`? Looks like `buildCommand` gets in the way?
