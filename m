From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control-headless: init at 1.30.3
Date: Mon, 25 May 2026 22:51:20 +0000
Message-ID: <522225.rc3300216019@nixpkgs.nixlore.dev>
In-Reply-To: <522225.rc3300044727@nixpkgs.nixlore.dev>
References: <522225@nixpkgs.nixlore.dev> <522225.rc3300044727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522225#discussion_r3300216019
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-stage-control-headless/package.nix b/pkgs/by-name/op/open-stage-control-headless/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  dontBuild = true;
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/lib/open-stage-control"
> +    cp -r ${finalAttrs.src}/* "$out/lib/open-stage-control/"

With this I get : 
```
./result/bin/open-stage-control                     
node:internal/modules/cjs/loader:1459
  throw err;
  ^

Error: Cannot find module '/nix/store/n00bwl75x806f1q1v2ix5sw5bajvjvzq-open-stage-control-headless-1.30.3/lib/open-stage-control'
    at Module._resolveFilename (node:internal/modules/cjs/loader:1456:15)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1066:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1071:22)
    at Module._load (node:internal/modules/cjs/loader:1242:25)
    at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
    at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:154:5)
    at node:internal/main/run_main_module:33:47 {
  code: 'MODULE_NOT_FOUND',
  requireStack: []
}

Node.js v24.14.1

```
