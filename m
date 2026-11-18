From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_123: init at 12.3.4
Date: Wed, 18 Nov 2026 08:43:34 +0000
Message-ID: <534850.c6973518296@nixpkgs.nixlore.dev>
In-Reply-To: <534850@nixpkgs.nixlore.dev>
References: <534850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534850#issuecomment-6973518296
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bumped and tested it again. there was a change in the cmake build system, that change will also affect the remaining mariadb q4 release, 11.8.10, 11.4.14, 10.11.20. thats why its version gated with a todo. the bump of the other versions just need to remove the gate and they should build correctly as well.

this passed for me

```
NIX_PATH= nix-build -A mariadb_123.client.tests
NIX_PATH= nix-build -A nixosTests.mysql.mariadb_123
NIX_PATH= nix-build -A nixosTests.mysql-backup.mariadb_123
NIX_PATH= nix-build -A nixosTests.mysql-autobackup.mariadb_123
NIX_PATH= nix-build -A nixosTests.mysql-replication.mariadb_123
NIX_PATH= nix-build -A nixosTests.mariadb-galera.mariadb_123
```
