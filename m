From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Tue, 28 Jul 2026 19:11:32 +0000
Message-ID: <490230.rc3668479072@nixpkgs.nixlore.dev>
In-Reply-To: <490230.rc3037498304@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.rc3037498304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r3668479072
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = writeShellScript "version-check" ''
> +    "$1" --version >/dev/null
> +    echo "${finalAttrs.version}"
> +  '';
> +  versionCheckProgramArg = "${placeholder "out"}/bin/playwright-cli";

You are completely right, and for exactly the reason you give. `writeShellScript` emits a plain `#!/bin/sh` script with no `set -e`, so `"$1" --version` failing did not stop anything, its real output was thrown away with `>/dev/null`, and the script then echoed a hardcoded `${finalAttrs.version}` that `versionCheckHook` dutifully matched against itself. It asserted nothing.

The reason I ended up there (rather than just using `versionCheckHook` as @natsukium reasonably asked earlier in this PR) is that `playwright-cli --version` does not report this package's version at all — it reports the bundled Playwright version:
```
$ playwright-cli --version
1.59.0-alpha-1771104257000
```
The package version is `0.1.1`, so `versionCheckHook` can never match, and there is no `versionCheckProgramArg` spelling that makes it match. Papering over that with a fake program was the wrong call.

So I have dropped `versionCheckHook` (and the now-unused `writeShellScript`) and replaced it with an install check that actually asserts something:
```nix
doInstallCheck = true;
# versionCheckHook is not usable here: `playwright-cli --version` reports the
# bundled Playwright version (e.g. "1.59.0-alpha-1771104257000"), not this
# package's version, so it can never match finalAttrs.version. Assert instead
# that the wrapped CLI actually starts and reports a plausible version.
installCheckPhase = ''
  runHook preInstallCheck

  versionOutput=$($out/bin/playwright-cli --version)
  echo "playwright-cli --version: $versionOutput"
  if ! grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+' <<<"$versionOutput"; then
    echo "unexpected 'playwright-cli --version' output" >&2
    exit 1
  fi

  runHook postInstallCheck
'';
```
This verifies what is actually verifiable here: that the wrapped CLI starts under Node and reports a plausible Playwright version.

I applied your `false` test to prove it is no longer vacuous. Overriding the installed binary with a stub that just exits non-zero now **fails** the build:
```
Running phase: installCheckPhase
error: Cannot build '/nix/store/sp5z6dbvq2j9a9zf019viz5cnzxl2k2v-playwright-cli-0.1.1.drv'.
$ echo $?
1
```
The old version passed that same test, which is precisely your point.

The unmodified package builds clean (`nix-build -A playwright-cli`), with the check printing the real value:
```
Running phase: installCheckPhase
playwright-cli --version: 1.59.0-alpha-1771104257000
```
I also squashed the fixup history into a single commit and retitled the PR to `playwright-cli: init at 0.1.1` to match the actually packaged version.

cc @natsukium since this backs out the `versionCheckHook` you asked for — happy to revisit if you see a way to make it work against an upstream `--version` that reports the vendored library version rather than its own.
