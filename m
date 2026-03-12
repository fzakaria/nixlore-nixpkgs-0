From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: 3.1.8 -> 3.1.9
Date: Thu, 12 Mar 2026 19:41:44 +0000
Message-ID: <495259.rc2926967617@nixpkgs.nixlore.dev>
In-Reply-To: <495259.patch.cec12e4f1fe2@nixpkgs.nixlore.dev>
References: <495259@nixpkgs.nixlore.dev> <495259.patch.cec12e4f1fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495259#discussion_r2926967617
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/node-modules.nix b/pkgs/by-name/eq/equibop/node-modules.nix
> @@ -50,8 +50,8 @@ stdenvNoCC.mkDerivation {
>  
>    outputHash =
>      {
> -      x86_64-linux = "sha256-os/+0Xb3N1NMtTMP/G9bhELoQF3kDfqzuKUP5RcelJI=";
> -      aarch64-linux = "sha256-EvHJQGtW62AOyMnWAEK0HsrwU875JrbMeqD+ctBEI3k=";
> +      x86_64-linux = "sha256-pJp4l0QJAg42gj/R4bq4P1iVtMehkvNs7hv9/3RmNsI=";
> +      aarch64-linux = "sha256-pJp4l0QJAg42gj/R4bq4P1iVtMehkvNs7hv9/3RmNsI="; # hash differs sometimes

I get this hash every time:
```suggestion
      aarch64-linux = "sha256-POIXQZ3ZruzfwF/6Kg6zRXdSrKtm56cBCMAvB5JTuJM=";
```

After this change it builds, previously it didn't build on aarch64 linux:
```console
equibop> $ bun run scripts/build/build.mts
equibop> Using prebuilt libvesktop binaries. Run `bun buildLibVesktop` and build again to build from source - see README.md for more details
equibop> 1734 | in your ".yarnrc.yml" file using the "supportedArchitectures" feature:
equibop> 1735 | https://yarnpkg.com/configuration/yarnrc/#supportedArchitectures
equibop> 1736 | Keep in mind that this means multiple copies of esbuild will be present.
equibop> 1737 | `;
equibop> 1738 |           }
equibop> 1739 |           throw new Error(`
equibop>                            ^
equibop> error:
equibop> You installed esbuild for another platform than the one you're currently using.
equibop> This won't work because esbuild is written with native code and needs to
equibop> install a platform-specific binary executable.
equibop>
equibop> Specifically the "@esbuild/linux-x64" package is present but this platform
equibop> needs the "@esbuild/linux-arm64" package instead. People often get into this
equibop> situation by installing esbuild on Windows or macOS and copying "node_modules"
equibop> into a Docker image that runs Linux, or by copying "node_modules" between
equibop> Windows and WSL environments.
equibop>
equibop> If you are installing with npm, you can try not copying the "node_modules"
equibop> directory when you copy the files over, and running "npm ci" or "npm install"
equibop> on the destination platform after the copy. Or you could consider using yarn
equibop> instead of npm which has built-in support for installing a package on multiple
equibop> platforms simultaneously.
equibop>
equibop> If you are installing with yarn, you can try listing both this platform and the
equibop> other platform in your ".yarnrc.yml" file using the "supportedArchitectures"
equibop> feature: https://yarnpkg.com/configuration/yarnrc/#supportedArchitectures
equibop> Keep in mind that this means multiple copies of esbuild will be present.
equibop>
equibop> Another alternative is to use the "esbuild-wasm" package instead, which works
equibop> the same way on all platforms. But it comes with a heavy performance cost and
equibop> can sometimes be 10x slower than the "esbuild" package, so you may also not
equibop> want to do that.
equibop>
equibop>       at generateBinPath (/build/source/node_modules/esbuild/lib/main.js:1739:21)
equibop>       at esbuildCommandAndArgs (/build/source/node_modules/esbuild/lib/main.js:1820:33)
equibop>       at ensureServiceIsRunning (/build/source/node_modules/esbuild/lib/main.js:1977:25)
equibop>       at context (/build/source/node_modules/esbuild/lib/main.js:1877:33)
equibop>       at createContext (/build/source/scripts/build/build.mts:47:25)
equibop>       at /build/source/scripts/build/build.mts:88:5
equibop>
equibop> Bun v1.3.9 (Linux arm64)
equibop> error: script "build" exited with code 1
```
