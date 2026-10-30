From: "buffyg" <buffyg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Fri, 30 Oct 2026 04:32:36 +0000
Message-ID: <579247.rc4420461485@nixpkgs.nixlore.dev>
In-Reply-To: <579247.rc4415629446@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev> <579247.rc4415629446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#discussion_r4420461485
X-GitHub-Login: buffyg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -232,6 +234,42 @@ stdenv.mkDerivation {
> [...]
> +    ''
> +    + lib.optionalString (lib.versionAtLeast version "9") ''
> +      # apps that publish with NativeAOT link brotli from nixpkgs
> +      substituteInPlace \
> +        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
> +        --replace-fail \
> +        '<LinkerArg Include="-Wl,--as-needed"' \
> +        '<LinkerArg Include="-L${lib.getLib brotli}/lib;-Wl,-rpath,${lib.getLib brotli}/lib" />

I'm not able to build brotli 1.2.1 for node in nixpkgs on nix-darwin using the upstream patch. Fails in test-worker-memory.js:

```
error: Cannot build '/nix/store/z26yq9s0k6nkn0j6mmdaf41v8qwr1ij0-nodejs-slim-24.21.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/4jmwki9qn56n8rv0c2syym04h5gsay14-nodejs-slim-24.21.0
         /nix/store/9zsg1lh9bjkkgs9rga8iwrhwgqbqjx37-nodejs-slim-24.21.0-libv8
         /nix/store/aasizb5yhzp2ns4xj91dj8q5lm5aaxgn-nodejs-slim-24.21.0-dev
         /nix/store/kas4kw9jr9sh5si550fcgbfblbmib5l9-nodejs-slim-24.21.0-npm
         /nix/store/ldpvmmdd8d61gar2np78xm3midgd7mk5-nodejs-slim-24.21.0-corepack
       Last 25 log lines:
       >   ...
       > ok 5367 known_issues/test-stdin-is-always-net.socket
       >   ---
       >   duration_ms: 428.89200
       >   ...
       > ok 5368 known_issues/test-stream-writable-sync-error
       >   ---
       >   duration_ms: 116.17300
       >   ...
       > ok 5369 known_issues/test-url-parse-conformance
       >   ---
       >   duration_ms: 235.03500
       >   ...
       > ok 5370 known_issues/test-vm-function-declaration-uses-define
       >   ---
       >   duration_ms: 152.91100
       >   ...
       > ok 5371 known_issues/test-vm-timeout-escape-nexttick
       >   ---
       >   duration_ms: 856.18900
       >   ...
       >
       > Failed tests:
       > out/Release/node /nix/var/nix/builds/nix-81402-461299554/node-v24.21.0/test/parallel/test-worker-memory.js
       > make: *** [Makefile:596: test-ci-js] Error 1
       For full logs, run:
         nix log /nix/store/z26yq9s0k6nkn0j6mmdaf41v8qwr1ij0-nodejs-slim-24.21.0.drv
error: Cannot build '/nix/store/z26yq9s0k6nkn0j6mmdaf41v8qwr1ij0-nodejs-slim-24.21.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/4jmwki9qn56n8rv0c2syym04h5gsay14-nodejs-slim-24.21.0
         /nix/store/9zsg1lh9bjkkgs9rga8iwrhwgqbqjx37-nodejs-slim-24.21.0-libv8
         /nix/store/aasizb5yhzp2ns4xj91dj8q5lm5aaxgn-nodejs-slim-24.21.0-dev
         /nix/store/kas4kw9jr9sh5si550fcgbfblbmib5l9-nodejs-slim-24.21.0-npm
         /nix/store/ldpvmmdd8d61gar2np78xm3midgd7mk5-nodejs-slim-24.21.0-corepack
       Last 25 log lines:
       >   ...
       > ok 5367 known_issues/test-stdin-is-always-net.socket
       >   ---
       >   duration_ms: 428.89200
       >   ...
       > ok 5368 known_issues/test-stream-writable-sync-error
       >   ---
       >   duration_ms: 116.17300
       >   ...
       > ok 5369 known_issues/test-url-parse-conformance
       >   ---
       >   duration_ms: 235.03500
       >   ...
       > ok 5370 known_issues/test-vm-function-declaration-uses-define
       >   ---
       >   duration_ms: 152.91100
       >   ...
       > ok 5371 known_issues/test-vm-timeout-escape-nexttick
       >   ---
       >   duration_ms: 856.18900
       >   ...
       >
       > Failed tests:
       > out/Release/node /nix/var/nix/builds/nix-81402-461299554/node-v24.21.0/test/parallel/test-worker-memory.js
       > make: *** [Makefile:596: test-ci-js] Error 1
       For full logs, run:
         nix log /nix/store/z26yq9s0k6nkn0j6mmdaf41v8qwr1ij0-nodejs-slim-24.21.0.drv
error: Cannot build '/nix/store/s7fjmivav2a4ggwsxgw775xli38sz9ch-fixup-yarn-lock-26.11.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d6jdbjk3gdkkvc7b63fgn676ffsmnn9p-fixup-yarn-lock-26.11
error: Cannot build '/nix/store/55rwlvgm04n709hy41a61k0dfrwrhk7a-nodejs-24.21.0-source.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ipx2lhih3xvanlim0vf7r1lz378m6wyy-nodejs-24.21.0-source
error: Cannot build '/nix/store/0qi8qd97fhkgmrb2kczs6ak8n6h7wld5-nodejs-24.21.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d2rcvk87jga0d1bks7ic9mc0kw1b9rn8-nodejs-24.21.0
error: Cannot build '/nix/store/q6vfl6kycjv85w7r9lacxvn4djmh9fxb-devcontainer-0.89.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5f6yxkamw2idamqi15wx8pad1sj2wpjg-devcontainer-0.89.0
error: Cannot build '/nix/store/ra85z4a4am6zyajnlxvcgjndwda4nr5j-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i7x6ibav2lb70w6gy93596mic2pwwkqz-system-applications
error: Cannot build '/nix/store/17h7npzkvjfh1r7rszq3qk6fs3hf250h-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jfwyjyyknx5nfvz5dq5njinklzmq302v-system-path
❌ git+file:///private/etc/nix-darwin/.claude/worktrees/agent-abc9f163dc1ae392b#darwinConfigurations.XXX.system
error: Cannot build '/nix/store/x1zrdxgp1c5na88kgh2z1ijnzv3k3kpv-darwin-system-26.11.bb0b90d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/33j2fghnvm381qzzzy2vxsqvdb8rw7f2-darwin-system-26.11.bb0b90d
```
