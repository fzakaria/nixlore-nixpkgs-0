From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.37.1 -> 1.37.2
Date: Sat, 22 Aug 2026 15:50:21 +0000
Message-ID: <555391.c5381258477@nixpkgs.nixlore.dev>
In-Reply-To: <555391@nixpkgs.nixlore.dev>
References: <555391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555391#issuecomment-5381258477
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my end the webvault fails to build and it looks like an out of memory situation. Weird that webpack requires 12GiB+ peak memory, I don't know if this is expected or a specific issue related to my system.

webvault log tail
```text
$ nix log /nix/store/z1i3kf25axsb9lr30qrkj4mbzj2jbrf3-vaultwarden-webvault-2026.7.0+0.drv | tail -n 50
> webpack

==================================================
envConfig
"Building web - OSS version"
==================================================
==================================================
envConfig
{
  "urls": {},
  "dev": {
    "port": 8081,
    "allowedHosts": "auto",
    "proxyApi": "http://localhost:4001",
    "proxyIdentity": "http://localhost:33657",
    "proxyEvents": "http://localhost:46274",
    "proxyNotifications": "http://localhost:61841",
    "proxyKeyConnector": "http://localhost:5000"
  },
  "flags": {
    "sdk": true
  },
  "devFlags": {}
}
==================================================
[BABEL] Note: The code generator has deoptimised the styling of /build/source/node_modules/@angular/core/fesm2022/_debug_node-chunk.mjs as it exceeds the max of 500KB.
[BABEL] Note: The code generator has deoptimised the styling of /build/source/node_modules/zxcvbn/lib/frequency_lists.js as it exceeds the max of 500KB.
npm error Lifecycle script `build:oss:selfhost:prod` failed with error:
npm error code 1
npm error path /build/source/apps/web
npm error workspace @bitwarden/web-vault@2026.7.0
npm error location /build/source/apps/web
npm error command failed
npm error command sh -c cross-env ENV=selfhosted NODE_ENV=production npm run build:oss
npm error Lifecycle script `dist:oss:selfhost` failed with error:
npm error code 1
npm error path /build/source/apps/web
npm error workspace @bitwarden/web-vault@2026.7.0
npm error location /build/source/apps/web
npm error command failed
npm error command sh -c npm run build:oss:selfhost:prod

ERROR: `npm run dist:oss:selfhost [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (dist:oss:selfhost) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555391 --package vaultwarden.tests.sqlite --package vaultwarden`
Commit: `b0e56b774ef5aef75a50a94a3244a8241f5729e5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vaultwarden.tests.sqlite

  :white_check_mark: 1 package built:

- vaultwarden
