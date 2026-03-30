From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Mon, 30 Mar 2026 07:48:34 +0000
Message-ID: <501366.rc3008120104@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3006055458@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3006055458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3008120104
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      hash = "sha256-CQt/bjMgx9CQydRDUJ9ZWI9tAuibkFobFSPBXTY66Zo=";
> +    })
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    export HOME=$(mktemp -d)
> +    pnpm run package | cat || true

I found this issue in another package: `rstudio` builds with the current derivation, but if I remove the [electron/packager patch](https://github.com/NixOS/nixpkgs/blob/c59f97678abc8839ac77c00928b7025608da2e42/pkgs/by-name/rs/rstudio/package.nix#L317-L318) it starts failing with the same error:
```console
rstudio>   [                                                                                                                                                                                 
rstudio>   3                                                                                                                                                                                 
rstudio>   9m                                                                                                                                                                                
rstudio>   h                                   
rstudio>   o                                   
rstudio>   o                                   
rstudio>   k                                   
rstudio>                                       
rstudio> An unhandled rejection has occurred inside Forge:
rstudio> RequestError: getaddrinfo EAI_AGAIN github.com
rstudio> at ClientRequest.<anonymous> (/build/source/src/node/desktop-build-x86_64/node_modules/got/dist/source/core/index.js:970:111)
rstudio>     at Object.onceWrapper (node:events:623:26)
rstudio>     at ClientRequest.emit (node:events:520:35)
rstudio>     at ClientRequest.emit (node:domain:489:12)
rstudio>     at origin.emit (/build/source/src/node/desktop-build-x86_64/node_modules/@szmarczak/http-timer/dist/source/index.js:43:20)
rstudio>     at emitErrorEvent (node:_http_client:108:11)
rstudio>     at TLSSocket.socketErrorListener (node:_http_client:575:5)
rstudio>     at TLSSocket.emit (node:events:508:28)
rstudio>     at TLSSocket.emit (node:domain:489:12)
rstudio>     at emitErrorNT (node:internal/streams/destroy:170:8)
rstudio>     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
rstudio>     at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
rstudio>     at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
rstudio> make[2]: *** [src/node/desktop/CMakeFiles/electron_build.dir/build.make:150: /build/source/src/node/desktop-build-x86_64/out] Error 1
rstudio> make[1]: *** [CMakeFiles/Makefile2:1798: src/node/desktop/CMakeFiles/electron_build.dir/all] Error 2
rstudio> make: *** [Makefile:156: all] Error 2

```
