From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redisinsight: electron_41 -> electron_43; redisinsight: 3.6.0 -> 3.8.0
Date: Fri, 21 Aug 2026 21:50:11 +0000
Message-ID: <555140.c5375777799@nixpkgs.nixlore.dev>
In-Reply-To: <555140@nixpkgs.nixlore.dev>
References: <555140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555140#issuecomment-5375777799
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package has several dependencies on remote resources:

https://github.com/redis/RedisInsight/blob/90490ebf545c901a81d3f9331e5d8730685b4d19/redisinsight/api/config/default.ts#L302-L345

thus not able to build it with nix due to these errors:
```
...
[Nest] 3890  - 08/21/2026, 8:03:43 PM   ERROR [LocalFeaturesConfigService] Unable to fetch remote config
[Nest] 3890  - 08/21/2026, 8:03:43 PM   ERROR [LocalFeaturesConfigService] AxiosError: getaddrinfo EAI_AGAIN raw.githubusercontent.com
    at AxiosError.from (/build/source/redisinsight/api/node_modules/axios/lib/core/AxiosError.js:77:24)
    at RedirectableRequest.handleRequestError (/build/source/redisinsight/api/node_modules/axios/lib/adapters/http.js:1051:27)
    at RedirectableRequest.emit (node:events:521:24)
    at RedirectableRequest.emit (node:domain:489:12)
    at ClientRequest.eventHandlers.<computed> (/build/source/redisinsight/api/node_modules/follow-redirects/index.js:56:24)
    at ClientRequest.emit (node:events:509:28)
    at ClientRequest.emit (node:domain:489:12)
    at emitErrorEvent (node:_http_client:112:11)
    at TLSSocket.socketErrorListener (node:_http_client:745:5)
    at TLSSocket.emit (node:events:521:24)
    at Axios.request (/build/source/redisinsight/api/node_modules/axios/lib/core/Axios.js:46:41)
    at processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async LocalFeaturesConfigService.fetchRemoteConfig (/build/source/redisinsight/api/src/modules/feature/local.features-config.service.ts:81:24)
    at async LocalFeaturesConfigService.getNewConfig (/build/source/redisinsight/api/src/modules/feature/local.features-config.service.ts:103:22)
    at async LocalFeaturesConfigService.sync (/build/source/redisinsight/api/src/modules/feature/local.features-config.service.ts:142:19) {
  isAxiosError: true,
...
```
Not quite clear how it was able to build in the first place.
