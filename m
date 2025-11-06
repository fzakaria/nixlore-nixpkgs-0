From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Thu, 06 Nov 2025 22:27:31 +0000
Message-ID: <455502.rc2501059331@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2500457896@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2500457896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2501059331
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib $out/bin $out/dist
> +    sed \
> +      -e 's#require.resolve("corepack/package.json")#"${placeholder "out"}/bin"#' \
> +      dist/lib/corepack.cjs > $out/lib/corepack.cjs
> +    node -p 'Object.keys(require("./package.json").publishConfig.bin).join("\0")' | while IFS= read -r -d "" binName; do

That doesn't seem to work (which is not surprising given this is a Yarn project, not npm)
```
Running phase: installPhase
Executing npmInstallHook
npm error code 127
npm error path /private/tmp/nix-build-corepack-0.34.1.drv-0/source
npm error command failed
npm error command sh -c run clean
npm error sh: line 1: run: command not found
npm notice
npm notice New major version of npm available! 10.9.3 -> 11.6.2
npm notice Changelog: https://github.com/npm/cli/releases/tag/v11.6.2
npm notice To update run: npm install -g npm@11.6.2
npm notice
npm error A complete log of this run can be found in: /private/tmp/nix-build-corepack-0.34.1.drv-0/tmp.eAdbXFKeqZ/.npm/_logs/2025-11-06T22_26_56_372Z-debug-0.log
jq: error (at <stdin>:7): Cannot index object with number
find: 'node_modules': No such file or directory
```
