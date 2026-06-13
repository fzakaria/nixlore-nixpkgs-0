From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papra: 26.4.0 -> 26.5.0
Date: Sat, 13 Jun 2026 09:18:45 +0000
Message-ID: <531079.c4698108500@nixpkgs.nixlore.dev>
In-Reply-To: <531079@nixpkgs.nixlore.dev>
References: <531079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531079#issuecomment-4698108500
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fully builds on Prapra 26.5.0 now but fails to start up due to the use of the new Nodejs `Temporal` API [enabled by default since Nodejs 26](https://nodejs.org/uk/blog/release/v26.0.0) somehow

```
Jun 13 08:16:16 doc-management tsx[540]: {"level":"error","message":"Invalid configuration: Temporal is not defined","timestampMs":1781338576180
,"namespace":"config","data":{"scriptName":"migrate-up","isDryRun":false,"error":{"message":"Temporal is not defined","name":"ReferenceError","s
tack":"ReferenceError: Temporal is not defined\n    at Object.parseRateLimitConfig (/nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib
/src/modules/app/rate-limit/rate-limit.config.models.ts:38:13)\n    at ~run (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib
/node_modules/valibot/dist/index.mjs:3223:25)\n    at ~run (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib/node_modules/val
ibot/dist/index.mjs:7253:100)\n    at Object.validate (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib/node_modules/valibot/
dist/index.mjs:305:26)\n    at validateConfigDefinitionElement (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib/node_modules
/figue/dist/index.js:62:52)\n    at validateConfigElement (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib/node_modules/figu
e/dist/index.js:75:52)\n    at validateConfig (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib/node_modules/figue/dist/index
.js:48:24)\n    at validateConfigElement (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib/node_modules/figue/dist/index.js:8
0:58)\n    at validateConfig (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhpyjd0f-papra-26.5.0/lib/node_modules/figue/dist/index.js:48:24)\n    a
t defineConfig (file:///nix/store/zccbisif104zbnfbfrcjlmj6yhp
```
Link to the Papra source file causing this error: https://github.com/papra-hq/papra/blob/d60250573bdf66c83d65c940281e01f73644912c/apps/papra-server/src/modules/app/rate-limit/rate-limit.config.models.ts#L41
