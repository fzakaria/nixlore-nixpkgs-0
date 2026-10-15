From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mysql97: init at 9.7.2
Date: Thu, 15 Oct 2026 04:53:32 +0000
Message-ID: <574249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574249
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MySQL 9.7 is the next long-term support (LTS) release after 8.4.

https://dev.mysql.com/doc/relnotes/mysql/9.7/en/news-9-7-0.html
https://dev.mysql.com/doc/relnotes/mysql/9.7/en/news-9-7-2.html

Assisted-by: Claude-Code

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
```bash
> nix-build -A mysql97 -A mysql97.client
/nix/store/04glkn94svi0fzxggkzc7lif079xf425-mysql-9.7.2
/nix/store/3qs3yz9lfczkhgq8k1108j20jwd93mhv-mysql-client-9.7.2
```
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
> D=$(mktemp -d); ./result/bin/mysqld --no-defaults --initialize-insecure --datadir=$D/data
./result/bin/mysqld --no-defaults --datadir=$D/data --socket=$D/s.sock --port=33097 --bind-address=127.0.0.1 --mysqlx=OFF &
sleep 5
./result-2/bin/mysql -uroot -h127.0.0.1 -P33097 -e "SELECT VERSION(); CREATE DATABASE t; CREATE TABLE t.x(i INT PRIMARY KEY); INSERT INTO t.x VALUES (42); SELECT * FROM t.x;"
./result-2/bin/mysqldump -uroot -h127.0.0.1 -P33097 t | grep -c INSERT
./result-2/bin/mysqladmin -uroot -h127.0.0.1 -P33097 shutdown; wait; rm -rf $D

[...]

2026-10-15T05:30:58.530593Z 0 [System] [MY-010931] [Server] /nix/store/04glkn94svi0fzxggkzc7lif079xf425-mysql-9.7.2/bin/mysqld: ready for connections. Version: '9.7.2'  socket: '/var/folders/r3/rwty102129n28cxxk2h7xpkh0000gn/T/tmp.IpTt5HHPSa/s.sock'  port: 33097  Source distribution.
+-----------+
| VERSION() |
+-----------+
| 9.7.2     |
+-----------+
+----+
| i  |
+----+
| 42 |
+----+

[...]

2026-10-15T05:31:03.468231Z 0 [System] [MY-015016] [Server] MySQL Server - end.
[1]  + done       ./result/bin/mysqld --no-defaults --datadir=$D/data --socket=$D/s.sock 
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
> nix run nixpkgs#nixpkgs-review -- pr 574249

================================================================================
PR #574249: mysql97: init at 9.7.2
================================================================================
Author: 81reap
Branch: 81reap:mysql-9.7.lts -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/574249
--------- Report for 'aarch64-darwin' ---------
1 package built:
mysql97

Logs can be found under:
/Users/praybh/.cache/nixpkgs-review/pr-574249/logs

$ /nix/store/nz903c5c4kdlr0ccvyyllwhbsh1pg83b-nix-2.34.8+1/bin/nix-shell --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/praybh/.cache/nixpkgs-review/pr-574249/nixpkgs --argstr nixpkgs-config-path /tmp/tmp91f_m3ia.nix --argstr attrs-path /Users/praybh/.cache/nixpkgs-review/pr-574249/attrs.nix --nix-path 'nixpkgs=/Users/praybh/.cache/nixpkgs-review/pr-574249/nixpkgs nixpkgs-overlays=/tmp/tmpe6342l4p' /nix/store/5h0bwa0l30w3a1wk4lgyxn86z1d5vh7n-nixpkgs-review-3.9.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574249
base-commit: a9acf16a38966404a3d11b2de5d5aecc677adf3a
