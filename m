From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.13.0 -> 8.14.0
Date: Sun, 14 Jun 2026 15:17:36 +0000
Message-ID: <531481.rc3409752876@nixpkgs.nixlore.dev>
In-Reply-To: <531481.patch.9f0e511369be@nixpkgs.nixlore.dev>
References: <531481@nixpkgs.nixlore.dev> <531481.patch.9f0e511369be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531481#discussion_r3409752876
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
> @@ -53,16 +55,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> +  preBuild = ''
>      export npm_config_nodedir=${nodejs}
> -    pnpm run prebuildify --strip false --arch "${stdenv.hostPlatform.node.arch}" --platform "${stdenv.hostPlatform.node.platform}"
> -    pnpm run build
>  
> -    runHook postBuild
> +    pnpm run prebuildify -- --strip false --arch ${stdenv.hostPlatform.node.arch} --platform ${stdenv.hostPlatform.node.platform}

`sqlcipher` no longer builds on linux due to these changes:
```
gyp: binding.gyp not found (cwd: /build/source/--strip) while trying to load binding.gyp
gyp ERR! configure error 
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack at ChildProcess.<anonymous> (/build/source/node_modules/.pnpm/node-gyp@11.1.0/node_modules/node-gyp/lib/configure.js:317:18)
gyp ERR! stack at ChildProcess.emit (node:events:509:28)
gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:295:12)
gyp ERR! System Linux 7.0.12
gyp ERR! command "/nix/store/q1r7qkrnbhakljr4j228v2yi2874jkl9-nodejs-slim-24.15.0/bin/node" "/build/source/node_modules/.pnpm/node-gyp@11.1.0/node_modules/node-gyp/bin/node-gyp.js" "rebuild" "--target=>
gyp ERR! cwd /build/source/--strip
gyp ERR! node -v v24.15.0
gyp ERR! node-gyp -v v11.1.0
gyp ERR! not ok 
node-gyp exited with 1
```
