From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rolldown: 1.0.0 -> 1.2.5
Date: Thu, 27 Aug 2026 14:25:36 +0000
Message-ID: <556982.c5440565042@nixpkgs.nixlore.dev>
In-Reply-To: <556982@nixpkgs.nixlore.dev>
References: <556982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556982#issuecomment-5440565042
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure looks like sandbox issue (although it ran in relaxed mode).

Darwin Error Log Details

https://github.com/0xaio/nixpkgs-review-gha/actions/runs/33072384156/job/98550005098#step:6:437
```
  rolldown>     Finished `release` profile [optimized] target(s) in 5m 55s
  rolldown> Error: spawn EPERM
  rolldown>     at ChildProcess.spawn (node:internal/child_process:420:11)
  rolldown>     at spawn (node:child_process:787:9)
  rolldown>     at execFile (node:child_process:349:17)
  rolldown>     at <anonymous> (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3690:5)
  rolldown>     at new Promise (<anonymous>)
  rolldown>     at executeProcessIncarnationCommand (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3689:10)
  rolldown>     at readPosixProcessIncarnation (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3669:27)
  rolldown>     at readProcessIncarnation (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3598:10)
  rolldown>     at getCurrentProcessIncarnation (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3346:17)
  rolldown>     at acquireReconciliationLock (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:1790:5) {
  rolldown>   errno: -1,
  rolldown>   code: 'EPERM',
  rolldown>   syscall: 'spawn'
  rolldown> }
  rolldown>  ELIFECYCLE  Command failed with exit code 1.
  rolldown>  ELIFECYCLE  Command failed with exit code 1.
  rolldown> /nix/build/nix-4786-2986322130/source/packages/rolldown:
  rolldown>  ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  rolldown@1.2.5 build-native:release: `pnpm run --sequential '/^build-(binding:release|js-glue)$/'`
  rolldown> Exit status 1
  error: Cannot build '/nix/store/1z7r43hxv9sjv9lgsx5wczlnhppvrzw4-rolldown-1.2.5.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/7i0wd91m5mr3sclvfa769v7bqyvwa0rq-rolldown-1.2.5
         Last 25 log lines:
         >    Compiling rolldown_plugin_vite_load_fallback v0.1.0 (/nix/build/nix-4786-2986322130/source/crates/rolldown_plugin_vite_load_fallback)
         >    Compiling rolldown_plugin_vite_transform v0.1.0 (/nix/build/nix-4786-2986322130/source/crates/rolldown_plugin_vite_transform)
         >    Compiling rolldown_plugin_vite_manifest v0.1.0 (/nix/build/nix-4786-2986322130/source/crates/rolldown_plugin_vite_manifest)
         >    Compiling num_cpus v1.17.0
         >     Finished `release` profile [optimized] target(s) in 5m 55s
         > Error: spawn EPERM
         >     at ChildProcess.spawn (node:internal/child_process:420:11)
         >     at spawn (node:child_process:787:9)
         >     at execFile (node:child_process:349:17)
         >     at <anonymous> (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3690:5)
         >     at new Promise (<anonymous>)
         >     at executeProcessIncarnationCommand (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3689:10)
         >     at readPosixProcessIncarnation (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3669:27)
         >     at readProcessIncarnation (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3598:10)
         >     at getCurrentProcessIncarnation (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:3346:17)
         >     at acquireReconciliationLock (/nix/build/nix-4786-2986322130/source/node_modules/.pnpm/@napi-rs+cli@3.8.6_@emnapi+core@2.0.0-alpha.4_@emnapi+runtime@2.0.0-alpha.4_@types+node_64ab33e7375455ca4dc8741bd05a0f6d/node_modules/@napi-rs/cli/src/utils/misc.ts:1790:5) {
         >   errno: -1,
         >   code: 'EPERM',
         >   syscall: 'spawn'
         > }
         >  ELIFECYCLE  Command failed with exit code 1.
         >  ELIFECYCLE  Command failed with exit code 1.
         > /nix/build/nix-4786-2986322130/source/packages/rolldown:
         >  ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  rolldown@1.2.5 build-native:release: `pnpm run --sequential '/^build-(binding:release|js-glue)$/'`
         > Exit status 1
         For full logs, run:
           nix log /nix/store/1z7r43hxv9sjv9lgsx5wczlnhppvrzw4-rolldown-1.2.5.drv
  error: Cannot build '/nix/store/5ba16qsnchcm720q63xz079z03va0abj-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/iybpx50x3gdpgnqby7i4v1qawxw7dbvr-review-shell
  1 package failed to build:
  rolldown
  ```
