From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.1 -> 1.35.2
Date: Wed, 21 Jan 2026 19:35:36 +0000
Message-ID: <478626.c3780790763@nixpkgs.nixlore.dev>
In-Reply-To: <478626@nixpkgs.nixlore.dev>
References: <478626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478626#issuecomment-3780790763
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 . This surprisingly fails for me on `x86_64-linux`:
```
xecuting npmBuildHook

> @bitwarden/web-vault@2025.12.1 dist:oss:selfhost
> npm run build:oss:selfhost:prod


> @bitwarden/web-vault@2025.12.1 build:oss:selfhost:prod
> cross-env ENV=selfhosted NODE_ENV=production npm run build:oss


> @bitwarden/web-vault@2025.12.1 build:oss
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
[BABEL] Note: The code generator has deoptimised the styling of /build/source/node_modules/@angular/core/fesm2022/debug_node.mjs as it exceeds the max of 500KB.
[BABEL] Note: The code generator has deoptimised the styling of /build/source/node_modules/@bitwarden/sdk-internal/bitwarden_wasm_internal_bg.wasm.js as it exceeds the max of 500KB.
npm error Lifecycle script `build:oss:selfhost:prod` failed with error:
npm error code 1
npm error path /build/source/apps/web
npm error workspace @bitwarden/web-vault@2025.12.1
npm error location /build/source/apps/web
npm error command failed
npm error command sh -c cross-env ENV=selfhosted NODE_ENV=production npm run build:oss
npm error Lifecycle script `dist:oss:selfhost` failed with error:
npm error code 1
npm error path /build/source/apps/web
npm error workspace @bitwarden/web-vault@2025.12.1
npm error location /build/source/apps/web
```
