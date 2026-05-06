From: "bb4242" <bb4242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaultwarden: webvault index.html is empty on aarch64-linux
Date: Wed, 06 May 2026 15:51:26 +0000
Message-ID: <517333.c4389793474@nixpkgs.nixlore.dev>
In-Reply-To: <517333@nixpkgs.nixlore.dev>
References: <517333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517333#issuecomment-4389793474
X-GitHub-Login: bb4242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related: I'm getting build failures for vaultwarden-webvault on nixos-25.11:

```
error: Cannot build '/nix/store/r8bzikac2n5m1czb6k65nfnaww7vy7sm-vaultwarden-webvault-2026.4.1+0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cri16b8aksbv72ivc710sjfr1ydnscj7-vaultwarden-webvault-2026.4.1+0
       Last 25 log lines:
       > [BABEL] Note: The code generator has deoptimised the styling of /build/source/node_modules/@angular/core/fesm2022/debug_node.mjs as it exceeds the max of 500KB.
       > [BABEL] Note: The code generator has deoptimised the styling of /build/source/node_modules/zxcvbn/lib/frequency_lists.js as it exceeds the max of 500KB.
       > npm error Lifecycle script `build:oss:selfhost:prod` failed with error:
       > npm error code 1
       > npm error path /build/source/apps/web
       > npm error workspace @bitwarden/web-vault@2026.4.1
       > npm error location /build/source/apps/web
       > npm error command failed
       > npm error command sh -c cross-env ENV=selfhosted NODE_ENV=production npm run build:oss
       > npm error Lifecycle script `dist:oss:selfhost` failed with error:
       > npm error code 1
       > npm error path /build/source/apps/web
       > npm error workspace @bitwarden/web-vault@2026.4.1
       > npm error location /build/source/apps/web
       > npm error command failed
       > npm error command sh -c npm run build:oss:selfhost:prod
       >
       > ERROR: `npm build` failed
```

Update: on further investigation, I think the error I'm seeing is be caused by some vaultwarden artifacts not yet being built and cached globally. That triggered a full local rebuild on my machine, which didn't have enough RAM to build everything. I don't know if this is expected behavior, or whether we should expect that the global cache is fully populated with all build artifacts prior to a new version of nixos-25.11 being released.
