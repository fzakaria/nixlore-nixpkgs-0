From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixodbcDrivers.sqlite: fix install phase
Date: Thu, 08 Oct 2026 02:09:18 +0000
Message-ID: <571224.c6050727396@nixpkgs.nixlore.dev>
In-Reply-To: <571224@nixpkgs.nixlore.dev>
References: <571224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571224#issuecomment-6050727396
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could've had this overlay
```
sqlite-connector-odbc=(prev.sqlite-connector-odbc or prev.unixodbcDrivers.sqlite).overrideAttrs(old:{installPhase=''install -Dm755 .libs/libsqlite3odbc-*.so $out/lib/libsqlite3odbc.so;install -Dm644 libsqlite3odbc.la $out/lib/libsqlite3odbc.la;mkdir -p $out/lib/odbc;ln -sf ../libsqlite3odbc.so $out/lib/odbc/libsqlite3odbc.so;for m in blobtoxy impexp csvtable zipfile;do if [ -f .libs/libsqlite3_mod_$m-*.so ];then install -Dm755 .libs/libsqlite3_mod_$m-*.so $out/lib/odbc/libsqlite3_mod_$m.so;[ -f libsqlite3_mod_$m.la ]&&install -Dm644 libsqlite3_mod_$m.la $out/lib/odbc/libsqlite3_mod_$m.la;fi;done;[ -f sqlite3odbc.h ]&&install -Dm644 sqlite3odbc.h $out/include/sqlite3odbc.h;for d in README ChangeLog license.txt;do [ -f $d ]&&install -Dm644 $d $out/share/doc/sqliteodbc/$d;done;'';});unixodbcDrivers=prev.unixodbcDrivers//{sqlite=final.sqlite-connector-odbc;};
```
Just that I would build lot BIG package/binary, myself and NOT doing them.
