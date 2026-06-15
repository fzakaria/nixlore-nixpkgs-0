From: "papalouf" <papalouf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Anytype_0.54.11_=E2=86=92_0.55.4?=
Date: Mon, 15 Jun 2026 19:35:44 +0000
Message-ID: <518740.c4711691629@nixpkgs.nixlore.dev>
In-Reply-To: <518740@nixpkgs.nixlore.dev>
References: <518740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518740#issuecomment-4711691629
X-GitHub-Login: papalouf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I seen v0.55.5 arrived on https://search.nixos.org/packages so I tried to install it (I had removed Anytype before to reboot, before trying that , to be sure there is no impact).

But I had build issue that broke completely the sequence.
```
./img/icon/bubble.svg referenced in ./img/icon/bubble.svg didn't resolve at build time, it will remain unchanged to be resolved at runtime

./img/theme/dark/icon/bubble.svg referenced in ./img/theme/dark/icon/bubble.svg didn't resolve at build time, it will remain unchanged to be resolved at runtime
node_modules/react-virtualized/dist/es/WindowScroller/utils/onScroll.js (1:0): Module level directives cause errors when bundled, "no babel-plugin-flow-react-proptypes" in "node_modules/react-virtualized/dist/es/WindowScroller/utils/onScroll.js" was ignored.

<--- Last few GCs --->

[2015:0x555558f0b000]    32168 ms: Scavenge (interleaved) 2020.6 (2056.2) -> 2014.1 (2056.7) MB, pooled: 7 MB, 12.79 / 0.00 ms  (average mu = 0.167, current mu = 0.024) allocation failure;
[2015:0x555558f0b000]    33007 ms: Mark-Compact 2021.6 (2057.5) -> 2014.4 (2058.5) MB, pooled: 6 MB, 823.14 / 0.00 ms  (average mu = 0.124, current mu = 0.082) allocation failure; scavenge might not succeed

FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----

 1: 0x5555557466de node::OOMErrorHandler(char const*, v8::OOMDetails const&) [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
 2: 0x555555c6b9b0  [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
 3: 0x555555c6bab6  [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
 4: 0x555555f6da37  [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
 5: 0x555555f6da6b  [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
 6: 0x555555f6de2b  [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
 7: 0x555555f81fec  [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
 8: 0x555555f862f0  [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
 9: 0x555556b98533  [/nix/store/5a8ysg1jnj8jmzzyfcfw7rvpvnp5rfpa-nodejs-24.15.0/bin/node]
error: script "build" was terminated by signal SIGABRT (Abort)
/nix/store/81ff57hcs8gjlnaqqhbilzxsvb5pfzaa-stdenv-linux/setup: line 1786:  2014 Aborted                    (core dumped) bun run build
error: Cannot build '/nix/store/c8dxr0gxjs3ri211mcs00gh0bzpnw68i-anytype-0.55.5.drv'.
       Reason: builder failed with exit code 134.
       Output paths:
         /nix/store/rwp9b97bgra3fnpx8saa6n129xb6fsf3-anytype-0.55.5
error: Cannot build '/nix/store/8f2sxs3fxicy7wll838ij6s6cqqy7cqy-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ar6z7kb4z5f73ql5ilj0p5zjv75ahxy1-system-path
error: Build failed due to failed dependency
error: Cannot build '/nix/store/hn2iq8zqx4lac27bm77rjybh4nxyz511-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mpsqj59hpi26wwxram1jz95xzl2384hf-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/47xqdmd56zs0w9firgcwlblrwaz8r66v-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rq30ysg11dghcgnb45b9ly8zbjjl6861-dbus-1
error: Cannot build '/nix/store/7xprlgsyxa6mah9hi0gjl1zifbia6l0n-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p0ww976l5isxdj5lrj4cxj34p1hzv517-etc
error: Cannot build '/nix/store/v4gf9938v9hiiqx3kmizzc1vklwbnsil-nixos-system-Haro-004-26.05.1947.a0374025a863.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/csxs4x8cjd0s1s98fzhxph4ipj14d6dc-nixos-system-Haro-004-26.05.1947.a0374025a863
error: Cannot build '/nix/store/cipl5rjj3c4irfjpk36lfmk5p414h2al-unit-accounts-daemon.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ccrljk9w1hnsvlvywyrfayjppgiysbqq-unit-accounts-daemon.service
error: Build failed due to failed dependency
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
(full terminal in attachment)

I'm not sure if you may need additional informations on that (I can provide my /etc/nixos/configuration.nix or other logs/infos, feel free to ask).

[issues on anytype v0.55.5 install.txt](https://github.com/user-attachments/files/28971234/issues.on.anytype.v0.55.5.install.txt)
