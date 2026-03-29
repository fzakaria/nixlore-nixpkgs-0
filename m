From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 12:32:15 +0000
Message-ID: <501366.rc3006154815@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3006055458@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3006055458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006154815
X-GitHub-Login: lnk3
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

For reference this is the error we skip
```js
❯ Finalizing package
✖ Copying files [FAILED: getaddrinfo EAI_AGAIN github.com]
✖ Preparing native dependencies [FAILED: getaddrinfo EAI_AGAIN github.com]
✖ Finalizing package [FAILED: getaddrinfo EAI_AGAIN github.com]
✖ Packaging for x64 on linux [FAILED: getaddrinfo EAI_AGAIN github.com]
✖ Packaging application [FAILED: getaddrinfo EAI_AGAIN github.com]

An unhandled rejection has occurred inside Forge:
RequestError: getaddrinfo EAI_AGAIN github.com
at ClientRequest.<anonymous> (/build/source/node_modules/.pnpm/got@11.8.6/node_modules/got/dist/source/core/index.js:970:111)
    at Object.onceWrapper (node:events:623:26)
    at ClientRequest.emit (node:events:520:35)
    at ClientRequest.emit (node:domain:489:12)
    at origin.emit (/build/source/node_modules/.pnpm/@szmarczak+http-timer@4.0.6/node_modules/@szmarczak/http-timer/dist/source/index.js:43:20)
    at emitErrorEvent (node:_http_client:108:11)
    at TLSSocket.socketErrorListener (node:_http_client:575:5)
    at TLSSocket.emit (node:events:508:28)
    at TLSSocket.emit (node:domain:489:12)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
 ELIFECYCLE  Command failed with exit code 1.

```
