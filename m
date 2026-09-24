From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unixODBCDrivers.sqlite: install phase fails, $out/lib not created
Date: Thu, 24 Sep 2026 02:08:21 +0000
Message-ID: <566377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566377
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sqlite` derivation in `pkgs/development/libraries/unixODBCDrivers/default.nix` fails at the install phase. The Makefile `install-3` target writes `libsqlite3odbc-0.99991.so` into `$out/lib/`, but the directory does not exist at that point. The build fails with `No such file or directory`.

The fix is a `preInstall` that creates the directory before install runs.

Log tail:

```
install: cannot create regular file '.../lib/libsqlite3odbc-0.99991.so': No such file or directory
make: *** [Makefile:156: install-3] Error 1
```

Workaround used locally: add ```preInstall = "mkdir -p $out/lib $out/lib/odbc";``` to the sqlite derivation via an overlay.

or

```(ufinal: uprev:{unixodbcDrivers=uprev.unixodbcDrivers//{sqlite=uprev.unixodbcDrivers.sqlite.overrideAttrs(old:{preInstall=(old.preInstall or "")+"mkdir -p $out/lib $out/lib/odbc;";});};})```
```(final: prev: {unixodbcDrivers=prev.unixodbcDrivers//{sqlite=prev.unixodbcDrivers.sqlite.overrideAttrs(old:{preInstall=(old.preInstall or "")+"mkdir -p $out/lib $out/lib/odbc;";});};})```
```let pm=pkgs-master.extend(final: prev:{unixodbcDrivers=prev.unixodbcDrivers//{sqlite=prev.unixodbcDrivers.sqlite.overrideAttrs(old:{preInstall=(old.preInstall or "")+"mkdir -p $out/lib $out/lib/odbc;";});};});in{nix=```


Affected revision: `6774f7bc253789b113a4f39285dc0fa100abeacc`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566377
