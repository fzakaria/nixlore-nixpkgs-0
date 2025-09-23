From: "UriZafrir" <UriZafrir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witsy: init at 2.14.0
Date: Tue, 23 Sep 2025 15:18:06 +0000
Message-ID: <445258.rc2372682062@nixpkgs.nixlore.dev>
In-Reply-To: <445258.rc2371272493@nixpkgs.nixlore.dev>
References: <445258@nixpkgs.nixlore.dev> <445258.rc2371272493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445258#discussion_r2372682062
X-GitHub-Login: UriZafrir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/witsy/package.nix b/pkgs/by-name/wi/witsy/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +        else .
> +        end
> +      )
> +    ' package-lock.json > package-lock.json.tmp
> +    mv package-lock.json.tmp package-lock.json
> +
> +    # Patch forge.config.ts to remove publisher reference
> +    sed -i '/@electron-forge\/publisher-github/d' forge.config.ts

i removed sed, but since i was using jq, i don't need substituteInPlace is needed.
i can keep it instead of sed, but i couldn't yet figure out why it's going to github, as i removed the packages that are going there and i still get the error:

error: builder for '/nix/store/6gh7m355wjnjh48hnq8n35wpd7csh96b-witsy-2.14.0.drv' failed with exit code 1;
       last 25 log lines:
       >
       > An unhandled rejection has occurred inside Forge:
       > RequestError: getaddrinfo EAI_AGAIN github.com
       > at ClientRequest.<anonymous> (/build/source/node_modules/got/dist/source/core/index.js:970:111)
       >     at Object.onceWrapper (node:events:634:26)
       >     at ClientRequest.emit (node:events:531:35)
       >     at ClientRequest.emit (node:domain:489:12)
       >     at ClientRequest.origin.emit (/build/source/node_modules/@szmarczak/http-timer/dist/source/index.js:43:20)
       >     at emitErrorEvent (node:_http_client:105:11)
       >     at TLSSocket.socketErrorListener (node:_http_client:518:5)
       >     at TLSSocket.emit (node:events:519:28)
       >     at TLSSocket.emit (node:domain:489:12)
       >     at emitErrorNT (node:internal/streams/destroy:170:8)
       >     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
       >     at processTicksAndRejections (node:internal/process/task_queues:90:21)
       >     at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
       >
       > ERROR: `npm build` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (package) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run:
         nix log /nix/store/6gh7m355wjnjh48hnq8n35wpd7csh96b-witsy-2.14.0.drv
