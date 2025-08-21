From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Thu, 21 Aug 2025 09:25:17 +0000
Message-ID: <435438.c3209723261@nixpkgs.nixlore.dev>
In-Reply-To: <435438@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#issuecomment-3209723261
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd only ask if it would be better to make this run on a timer instead. Vacuuming on every single startup of the daemon seems a bit excessive – as many restarts will be the result of trivial configuration changes, and I doubt the size of the database would balloon that much between two invocations. Maybe this could take some inspiration from `nix.gc` instead?

The [commit that removed this feature from nix](https://github.com/NixOS/nix/commit/8299aaf07988a3ca7ecda3526b7e25a885550db5) mentions that running the `vacuum` while the database is being accessed by other processes leads to a big WAL file. This aligns with what the [sqlite vacuum docs](https://www.sqlite.org/lang_vacuum.html#how_vacuum_works) mention about how vacuum works.

How long this takes to run depends on the size of the database and the state of the database. Under what I consider to be normal circumstances where the nix database is a couple of MB in size it takes less than 100ms even on slow hardware:
```
$ ls -laht /nix/var/nix/db/db.sqlite
-rw-r--r-- 1 root root 7.4M Aug 21 09:09 /nix/var/nix/db/db.sqlite

$ time sqlite3 /nix/var/nix/db/db.sqlite vacuum

real    0m0.080s
user    0m0.024s
sys     0m0.042s
```

If however you have a large database, the time it needs really depends on the state of the database. On a 3.7GB database file it took ~50 seconds to run `vacuum` when there was nothing to do and the file remained at 3.7GB. When I deleted ~6 million gc-roots that weren't needed anymore from the system and rerun the `vacuum` it finished in 0.8 seconds and compacted the database down to ~8MB from 3.7GB.

As such, I think it's fine to run this on every nix daemon start for most use cases and it will only be slow for large build hosts or hosts that do something "weird" with Nix.
