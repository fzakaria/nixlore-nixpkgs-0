From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm / rocmPackages.miopen: ROCm training fails with MIOpen SQLite schema mismatch ("table config has no column named mode")
Date: Wed, 11 Mar 2026 20:02:21 +0000
Message-ID: <498893.c4041854258@nixpkgs.nixlore.dev>
In-Reply-To: <498893@nixpkgs.nixlore.dev>
References: <498893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498893#issuecomment-4041854258
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a standalone reproducer for the MIOpen failure, tested on a gfx1030 box.

```sh
$ env (nix build github:nixos/nixpkgs/c1c21ed52282e642a16ad0154039bdc77a31dbd9#rocmPackages.miopen -L -j0 --print-out-paths --no-link)/bin/MIOpenDriver bnorm -n 16 -c 16 -H 512 -W 512 -m 1 -F 1 -s 1 -r 1
MIOpenDriver bnorm -n 16 -c 16 -H 512 -W 512 -m 1 -F 1 -s 1 -r 1
PRNG seed: 12345678
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
MIOpen Error: hoshitsuki-nixos:/build/source/src/sqlite_db.cpp:298: SQLite prepare error: Internal error while accessing SQLite database: no such column: mode
Forward train batch norm verification FAILED on running mean: 0.77946
Forward train batch norm verification FAILED on running variance: 0.591368
Forward train batch norm verification FAILED on saved mean: 0.99967
max difference in saved mean: 0
Forward train batch norm verification FAILED on saved inverse variance: 0.999513
Forward batch norm verification FAILED on output: 0.290422
```

Please still send your full torch example flake&script so I can verify the whole training scenario works when I resolve this immediate issue, reduces the chance you have to wait for separate individually landed fixes.
