From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Sun, 24 Aug 2025 02:46:56 +0000
Message-ID: <434721.r3149075285@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#pullrequestreview-3149075285
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update!

I've had a look at the test failure, and I'm not sure where it's supposed to be installed but test fails with 404 error on e.g. `common/common-util.js` and other files in cryptpad `src` dir

After adding symlinks from ../../src/common/* to www/common (including files in subdirectories) then at least the selenium test passes, I didn't check further (yet)
```
lrwxrwxrwx 1 nix nix     23 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/rpc.js -> ../../src/common/rpc.js
lrwxrwxrwx 1 nix nix     26 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/notify.js -> ../../src/common/notify.js
lrwxrwxrwx 1 nix nix     26 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/pinpad.js -> ../../src/common/pinpad.js
lrwxrwxrwx 1 nix nix     28 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/cryptget.js -> ../../src/common/cryptget.js
lrwxrwxrwx 1 nix nix     30 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/recurrence.js -> ../../src/common/recurrence.js
lrwxrwxrwx 1 nix nix     31 Aug 24 11:28 result/lib/node_modules/cryptpad/www/common/common-hash.js -> ../../src/common/common-hash.js
lrwxrwxrwx 1 nix nix     31 Aug 24 11:28 result/lib/node_modules/cryptpad/www/common/common-util.js -> ../../src/common/common-util.js
lrwxrwxrwx 1 nix nix     31 Aug 24 11:31 result/lib/node_modules/cryptpad/www/common/cache-store.js -> ../../src/common/cache-store.js
lrwxrwxrwx 1 nix nix     31 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/user-object.js -> ../../src/common/user-object.js
lrwxrwxrwx 1 nix nix     33 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/proxy-manager.js -> ../../src/common/proxy-manager.js
lrwxrwxrwx 1 nix nix     34 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/events-channel.js -> ../../src/common/events-channel.js
lrwxrwxrwx 1 nix nix     34 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/network-config.js -> ../../src/common/network-config.js
lrwxrwxrwx 1 nix nix     35 Aug 24 11:28 result/lib/node_modules/cryptpad/www/common/common-feedback.js -> ../../src/common/common-feedback.js
lrwxrwxrwx 1 nix nix     35 Aug 24 11:28 result/lib/node_modules/cryptpad/www/common/common-realtime.js -> ../../src/common/common-realtime.js
lrwxrwxrwx 1 nix nix     36 Aug 24 11:28 result/lib/node_modules/cryptpad/www/common/common-constants.js -> ../../src/common/common-constants.js
lrwxrwxrwx 1 nix nix     37 Aug 24 11:28 result/lib/node_modules/cryptpad/www/common/common-credential.js -> ../../src/common/common-credential.js
lrwxrwxrwx 1 nix nix     38 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/user-object-setter.js -> ../../src/common/user-object-setter.js
lrwxrwxrwx 1 nix nix     39 Aug 24 11:28 result/lib/node_modules/cryptpad/www/common/common-signing-keys.js -> ../../src/common/common-signing-keys.js
lrwxrwxrwx 1 nix nix     40 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/outer/login-block.js -> ../../../src/common/outer/login-block.js
lrwxrwxrwx 1 nix nix     41 Aug 24 11:35 result/lib/node_modules/cryptpad/www/common/outer/http-command.js -> ../../../src/common/outer/http-command.js
lrwxrwxrwx 1 nix nix     49 Aug 24 11:29 result/lib/node_modules/cryptpad/www/common/onlyoffice/current-version.js -> ../../../src/common/onlyoffice/current-version.js
```
