From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-peering-manager: init at 0.3.1
Date: Wed, 10 Jun 2026 20:46:38 +0000
Message-ID: <530507.c4674322609@nixpkgs.nixlore.dev>
In-Reply-To: <530507@nixpkgs.nixlore.dev>
References: <530507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530507#issuecomment-4674322609
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to build playwright on master right now, (dependency of django-polymorphic, which again is dependency of netbox-routing), works a 1000 commits back (package hasn't been adjusted in the last 1000). I'm going to try to build on rebased master again in a few days

> playwright> ==== Starting parallel group
playwright> ==== Parallel group finished in 0 ms
playwright> ==== Running node utils/generate_clip_paths.js in /build/source
playwright> (node:623) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
playwright> (Use `node --trace-deprecation ...` to show where the warning was created)
playwright> node:events:487
playwright>       throw er; // Unhandled 'error' event
playwright>       ^
playwright> 
playwright> Error: spawn /bin/sh ENOENT
playwright>     at ChildProcess._handle.onexit (node:internal/child_process:287:19)
playwright>     at onErrorNT (node:internal/child_process:508:16)
playwright>     at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
playwright> Emitted 'error' event on ChildProcess instance at:
playwright>     at ChildProcess._handle.onexit (node:internal/child_process:293:12)
playwright>     at onErrorNT (node:internal/child_process:508:16)
playwright>     at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
playwright>   errno: -2,
playwright>   code: 'ENOENT',
playwright>   syscall: 'spawn /bin/sh',
playwright>   path: '/bin/sh',
playwright>   spawnargs: [ '-c', 'node utils/generate_clip_paths.js' ]
playwright> }
playwright> 
playwright> Node.js v24.15.0
playwright> 
playwright> ERROR: `npm run build [...]` failed
playwright> 
playwright> Here are a few things you can try, depending on the error:
playwright> 1. Make sure your build script (build) exists
playwright>   If there is none, set `dontNpmBuild = true`.
playwright> 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
playwright>   See https://github.com/webpack/webpack/issues/14532 for more information.
playwright> 
error: Cannot build '/nix/store/zxlk9zylq2g4i3ga2aimkzxdjp0zvbb6-playwright-1.60.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/k95788x846xbi0ch3awcgamvidsqiwjq-playwright-1.60.0
       Last 25 log lines:
       > Error: spawn /bin/sh ENOENT
       >     at ChildProcess._handle.onexit (node:internal/child_process:287:19)
       >     at onErrorNT (node:internal/child_process:508:16)
       >     at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
       > Emitted 'error' event on ChildProcess instance at:
       >     at ChildProcess._handle.onexit (node:internal/child_process:293:12)
       >     at onErrorNT (node:internal/child_process:508:16)
       >     at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
       >   errno: -2,
       >   code: 'ENOENT',
       >   syscall: 'spawn /bin/sh',
       >   path: '/bin/sh',
       >   spawnargs: [ '-c', 'node utils/generate_clip_paths.js' ]
       > }
       >
       > Node.js v24.15.0
       >
       > ERROR: `npm run build [...]` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (build) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run:
         nix log /nix/store/zxlk9zylq2g4i3ga2aimkzxdjp0zvbb6-playwright-1.60.0.drv
error: Cannot build '/nix/store/8463zxpfnq4737iwkxjljdndhvl2b54p-playwright-core-1.60.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h7a6ms750zz9xscnczb91bw2imgim2xp-playwright-core-1.60.0
error: Build failed due to failed dependency
error: Cannot build '/nix/store/2rmhf0mig3q7zvm3fq3qbbjx0kvaf605-driver-location.patch.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pzpgi6h7ibwkqlml4h30lrq7xlfjmr8f-driver-location.patch
error: Cannot build '/nix/store/lq73g6pqamhjqicznc3g7jhykf9a351i-python3.13-playwright-1.60.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/082fv7a8dxl8yi020s14pynlzpxxhdxq-python3.13-playwright-1.60.0
         /nix/store/49bnvhi3snpdhwl306402fz8kd6gcs5j-python3.13-playwright-1.60.0-dist
error: Build failed due to failed dependency
error: Cannot build '/nix/store/3n7x26cr4fizxqij5zsi3k2xv281p45v-python3.13-pytest-playwright-0.7.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gl7gynscbi0awmi3iwzh2q51gphiq1bh-python3.13-pytest-playwright-0.7.2-dist
         /nix/store/w2iq4w1gz3x4rcrafa79pg1hvhqilpgw-python3.13-pytest-playwright-0.7.2
error: Build failed due to failed dependency
error: Cannot build '/nix/store/5n73vdn65cvjy6qhmq5vhh0g1hk83nb5-python3.13-django-polymorphic-4.5.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cqhyrdddsxq2y8pj5wnaih0kkn22cpjk-python3.13-django-polymorphic-4.5.2-dist
         /nix/store/rh8fzgrzvh7z93c0995wzxqfwz31ddqp-python3.13-django-polymorphic-4.5.2
error: Build failed due to failed dependency
error: Cannot build '/nix/store/3rbbp6hq3m8wzsrxvphsvcn42f20rq07-python3.13-django-rest-polymorphic-0.1.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/acv7rpmm6pk13h5yy2znbpi9im4r83aa-python3.13-django-rest-polymorphic-0.1.10
         /nix/store/gzxcpxh275424jk7gmlfr6yv5yi177kv-python3.13-django-rest-polymorphic-0.1.10-dist
error: Cannot build '/nix/store/hhsmdk40vbzvrbi1ajdsgma44vrndqzb-python3.13-drf-spectacular-0.29.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/18vb328kxsn77lm954ga3fw50sdhpzsd-python3.13-drf-spectacular-0.29.0-dist
         /nix/store/q2yfpg8p4r40cc82jbplxavrvrv08yxb-python3.13-drf-spectacular-0.29.0
error: Cannot build '/nix/store/a21ia5bavdkxnxmz47c65bzk2ibkj9b4-python3.13-netbox-routing-0.4.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/13v6n18djkypzx7p6s22ajbi25qx8nxp-python3.13-netbox-routing-0.4.3
         /nix/store/jzdprvs27frb963zadfzhi0dsw9i40mg-python3.13-netbox-routing-0.4.3-dist
error: Cannot build '/nix/store/0zy2s18dcrzgm4id91975n76l72b9j5f-python3.13-strawberry-django-0.86.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0yh75nxyv7k06mav0apkkq7yksx8dzmf-python3.13-strawberry-django-0.86.0-dist
         /nix/store/c2f98wzq5lkcv8fgljngfbplid0qk7di-python3.13-strawberry-django-0.86.0
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/jqm88lbmbz7rnxlsaqawpqiih225r7zj-netbox-4.5.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bgda80z73ilyq4469mzifa8jm21slgil-netbox-4.5.9
error: Cannot build '/nix/store/x1qhcxfzpmjgw4q4lbbbylkkka22gkkp-python3.13-netbox-peering-manager-0.2.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2b2fcpm3ns2ixnkqkp0481lwk7k8nia1-python3.13-netbox-peering-manager-0.2.1-dist
         /nix/store/3qlblik25p65f9a0xzj4rzb8nxhy9p66-python3.13-netbox-peering-manager-0.2.1
error: Build failed due to failed dependency
