From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupytext: 1.17.2 -> 1.17.3
Date: Sat, 04 Oct 2025 21:51:31 +0000
Message-ID: <448379.c3368560505@nixpkgs.nixlore.dev>
In-Reply-To: <448379@nixpkgs.nixlore.dev>
References: <448379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448379#issuecomment-3368560505
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:
```
Executing yarnBerryConfigHook
Validating consistency between /build/source/jupyterlab/yarn.lock and /nix/store/n4hs59pck9ipbnrw77zwxq2m9kpfxj6b-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: ┌ Resolution step
➤ YN0001: │ RequestError: getaddrinfo EAI_AGAIN registry.yarnpkg.com
    at ClientRequest.<anonymous> (/nix/store/kx8h30kqgnh3dp9z6np6mnz65633pbcr-yarn-berry-offline-3.8.7/bin/yarn:195:14340)
    at Object.onceWrapper (node:events:634:26)
    at ClientRequest.emit (node:events:531:35)
    at o.emit (/nix/store/kx8h30kqgnh3dp9z6np6mnz65633pbcr-yarn-berry-offline-3.8.7/bin/yarn:190:90286)
    at emitErrorEvent (node:_http_client:105:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:519:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
➤ YN0000: └ Completed in 7s 313ms
➤ YN0000: Failed with errors in 7s 315ms
```
I am not familiar with yarn, but it seems like a dependency fetching issue...
