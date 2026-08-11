From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgactive: init at 2.1.8
Date: Tue, 11 Aug 2026 07:35:52 +0000
Message-ID: <551368.r4903796451@nixpkgs.nixlore.dev>
In-Reply-To: <551368@nixpkgs.nixlore.dev>
References: <551368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551368#pullrequestreview-4903796451
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551368`
Commit: `d4276bea858f5f183fc03fc0dfc539324ef3660e`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- postgresql14Packages.pgactive
- postgresql15Packages.pgactive
- postgresql16Packages.pgactive
- postgresql17Packages.pgactive
- postgresqlPackages.pgactive (postgresql18Packages.pgactive)
- postgresql19Packages.pgactive

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- postgresql14Packages.pgactive
- postgresql15Packages.pgactive
- postgresql16Packages.pgactive
- postgresql17Packages.pgactive
- postgresqlPackages.pgactive (postgresql18Packages.pgactive)
- postgresql19Packages.pgactive

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql19Packages.pgactive

  :white_check_mark: 5 packages built:

- postgresql14Packages.pgactive
- postgresql15Packages.pgactive
- postgresql16Packages.pgactive
- postgresql17Packages.pgactive
- postgresqlPackages.pgactive (postgresql18Packages.pgactive)

---

postgresql19Packages.pgactive
<pre>  117 | StaticAssertDecl(PGAIO_RESULT_ID_BITS +
      | ^
      | int
/nix/store/ffsxjwbdgzckhrizanl2j01lq11jks2a-postgresql-19beta2-dev/include/server/c.h:1016:2: note: expanded from macro &#x27;StaticAssertDecl&#x27;
 1016 |         static_assert(condition, errmessage)
      |         ^
In file included from ../src/pgactive.c:24:
In file included from ../include/pgactive.h:22:
In file included from /nix/store/ffsxjwbdgzckhrizanl2j01lq11jks2a-postgresql-19beta2-dev/include/server/replication/logical.h:15:
In file included from /nix/store/ffsxjwbdgzckhrizanl2j01lq11jks2a-postgresql-19beta2-dev/include/server/replication/slot.h:18:
In file included from /nix/store/ffsxjwbdgzckhrizanl2j01lq11jks2a-postgresql-19beta2-dev/include/server/replication/walreceiver.h:21:
In file included from /nix/store/ffsxjwbdgzckhrizanl2j01lq11jks2a-postgresql-19beta2-dev/include/server/replication/logicalproto.h:19:
In file included from /nix/store/ffsxjwbdgzckhrizanl2j01lq11jks2a-postgresql-19beta2-dev/include/server/utils/rel.h:28:
In file included from /nix/store/ffsxjwbdgzckhrizanl2j01lq11jks2a-postgresql-19beta2-dev/include/server/storage/smgr.h:18:
/nix/store/ffsxjwbdgzckhrizanl2j01lq11jks2a-postgresql-19beta2-dev/include/server/storage/aio_types.h:121:18: error: expected parameter declarator
  121 | StaticAssertDecl(sizeof(PgAioResult) == 8,
      |                  ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
7 warnings and 20 errors generated.
ninja: build stopped: subcommand failed.</pre>

---

Build failure for aarch64-darwin on PG19 ~~might be worth reporting upstream. Not a blocker for this PR, though, because PG19 is still in beta.~~ [reported upstream](https://github.com/aws/pgactive/issues/326).
