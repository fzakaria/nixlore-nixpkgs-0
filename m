From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: 3.1.0 -> 3.3.0
Date: Mon, 24 Aug 2026 05:44:16 +0000
Message-ID: <555912.r5004837297@nixpkgs.nixlore.dev>
In-Reply-To: <555912@nixpkgs.nixlore.dev>
References: <555912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555912#pullrequestreview-5004837297
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It fails to build:

```
$ nix-build -A scanservjs --builders ''
these 3 derivations will be built:
  /nix/store/px8hj7awj6ffpcamsaf95ywrmnn8n6aq-nodejs-24.19.0.drv
  /nix/store/zy2zcan2lrcmagz7vpnsm5h4nkrski8h-scanservjs-3.3.0-npm-deps.drv
  /nix/store/lwa5m93ckmk6aplz2ajvizv1r48d6b5x-scanservjs-3.3.0.drv
these 5 paths will be fetched (102.7 KiB download, 1.7 MiB unpacked):
  /nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0
  /nix/store/h440zq6ibx3g8ib6i616h2cnvrwj055i-nodejs-24.19.0-source
  /nix/store/8vr9fsvass61nd92x1l8a3kcf2ki2zs0-nodejs-install-executables
  /nix/store/w3b69xampfqj6r9wws18sjjpv73360b9-npm-config-hook
  /nix/store/bhvvdcnkahwdzrz7v16z51yrmrhs2z92-npm-install-hook
copying path '/nix/store/h440zq6ibx3g8ib6i616h2cnvrwj055i-nodejs-24.19.0-source' from 'https://cache.nixos.org'...
copying path '/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0' from 'https://cache.nixos.org'...
waiting for lock on '/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0'...
building '/nix/store/zy2zcan2lrcmagz7vpnsm5h4nkrski8h-scanservjs-3.3.0-npm-deps.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/qvmjjggasicg4f2aqpf8w4ciaz4saj9r-source
source root is source
Running phase: patchPhase
applying patch /nix/store/w4157qqizx4sw1jqdasp9nwpsmcnb8mx-nix-compatibility.patch
patching file app-server/src/application.js
patching file app-server/src/classes/user-options.js
patching file app-server/src/express-configurer.js
Hunk #1 succeeded at 168 with fuzz 1 (offset 2 lines).
Hunk #2 succeeded at 223 (offset 2 lines).
/nix/store/yld1xbwk79r51nqx8q1mmlgzpxx17zwr-stdenv-linux-no-cc/setup: line 264: npmConfigHook: command not found
error: Cannot build '/nix/store/zy2zcan2lrcmagz7vpnsm5h4nkrski8h-scanservjs-3.3.0-npm-deps.drv'.
```
