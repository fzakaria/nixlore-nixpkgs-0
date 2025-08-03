From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equicord, equibop: updates
Date: Sun, 03 Aug 2025 11:01:52 +0000
Message-ID: <428217.c3148342042@nixpkgs.nixlore.dev>
In-Reply-To: <428217@nixpkgs.nixlore.dev>
References: <428217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428217#issuecomment-3148342042
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NotAShelf I tried out the first PR that introduced equibop and support for using system equicord (https://github.com/nixos/nixpkgs/pull/349863), and ran into the same error:

```console
/nix/store/dqpjqy8b6m0lb01b9jy2859sab9772nf-gvfs-1.57.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_variant_builder_init_static
Failed to load module: /nix/store/dqpjqy8b6m0lb01b9jy2859sab9772nf-gvfs-1.57.2/lib/gio/modules/libgvfsdbus.so
(node:29076) UnhandledPromiseRejectionWarning: Error: Cannot find module '/nix/store/y40is2xli1v5zvlndh12i1ln3kpfrngb-equicord-1.10.4'
Require stack:
- /nix/store/4dp3jmjvjyy3ww0dm1w0722x5ny626iq-equibop-2.0.9/opt/Equibop/resources/app.asar/dist/js/main.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1232:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:124038)
    at Module._load (node:internal/modules/cjs/loader:1058:27)
    at c._load (node:electron/js2c/node_init:2:17025)
    at Module.require (node:internal/modules/cjs/loader:1318:19)
    at require (node:internal/modules/helpers:179:18)
    at VCDMain:26:5652
    at VCDMain:1:2813
    at Le (VCDMain:26:4946)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:29076) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
```

Since that feature didn't work before, I don't think it should be a blocker for merging this PR
