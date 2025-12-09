From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: Use `-q` option to decrease verbosity
Date: Tue, 09 Dec 2025 20:34:21 +0000
Message-ID: <468229.c3634167933@nixpkgs.nixlore.dev>
In-Reply-To: <468229@nixpkgs.nixlore.dev>
References: <468229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468229#issuecomment-3634167933
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out mandb has a `-q` option! This prevents all output on my system, but it does seem to still print some errors when it fails.

(click to reveal errors, quite long)
```
 man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/hu/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/hu/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/hr/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/hr/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/id/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/id/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/sl/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/sl/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/pl/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/pl/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/nl/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/nl/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/fr/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/fr/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/ro/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/ro/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/it/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/it/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/sv/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/sv/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/cs/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/cs/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/ja/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/ja/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/zh_TW/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/zh_TW/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/sr/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/sr/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/es/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/es/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/uk/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/uk/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/fi/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/fi/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/zh_CN/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/zh_CN/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/de/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/de/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/pt/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/pt/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/da/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/da/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/pt_BR/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/pt_BR/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/ko/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/ko/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/tr/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/tr/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't chmod /var/cache/man/ru/CACHEDIR.TAG: Operation not permitted
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't remove /var/cache/man/ru/CACHEDIR.TAG: Permission denied
man-cache> /nix/store/7kv7jjn3y7g2lvajn5b41qsdahvcx2ay-man-db-2.13.1/bin/mandb: can't create index cache /var/cache/man/oldlocal/23557: No such file or directory
error: builder for '/nix/store/cd9jcin895i2pdb1r88p6iajlc8viqda-man-cache.drv' failed with exit code 2
```
What are your thoughts on using this option?
