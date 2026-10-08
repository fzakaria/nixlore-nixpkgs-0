From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixodbcDrivers.sqlite: fix install phase
Date: Thu, 08 Oct 2026 19:25:25 +0000
Message-ID: <571224.c6067412492@nixpkgs.nixlore.dev>
In-Reply-To: <571224@nixpkgs.nixlore.dev>
References: <571224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571224#issuecomment-6067412492
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[bureaucracyedit.nix.txt](https://github.com/user-attachments/files/33220682/bureaucracyedit.nix.txt)
[firstiteration.nix.txt](https://github.com/user-attachments/files/33220691/firstiteration.nix.txt)
[noedit.nix.txt](https://github.com/user-attachments/files/33220695/noedit.nix.txt)
```
~/Downloads
❯ diff3 noedit.nix.txt firstiteration.nix.txt bureaucracyedit.nix.txt
====
1:147,152c
      installTargets = [ "install-3" ];
  
      # move libraries to $out/lib where they're expected to be
      postInstall = ''
        mkdir -p "$out/lib"
        mv "$out"/*.* "$out/lib"
2:147,161c
      installPhase = ''
        install -Dm755 .libs/libsqlite3odbc-*.so $out/lib/libsqlite3odbc.so
        install -Dm644 libsqlite3odbc.la $out/lib/libsqlite3odbc.la
        mkdir -p $out/lib/odbc
        ln -sf ../libsqlite3odbc.so $out/lib/odbc/libsqlite3odbc.so
        for m in blobtoxy impexp csvtable zipfile; do
          if [ -f .libs/libsqlite3_mod_$m-*.so ]; then
            install -Dm755 .libs/libsqlite3_mod_$m-*.so $out/lib/odbc/libsqlite3_mod_$m.so
            [ -f libsqlite3_mod_$m.la ] && install -Dm644 libsqlite3_mod_$m.la $out/lib/odbc/libsqlite3_mod_$m.la
          fi
        done
        [ -f sqlite3odbc.h ] && install -Dm644 sqlite3odbc.h $out/include/sqlite3odbc.h
        for d in README ChangeLog license.txt; do
          [ -f $d ] && install -Dm644 $d $out/share/doc/sqliteodbc/$d
        done
3:147,161c
      # The upstream `install-3` target can fail when the library directory does
      # not exist, so create it and run the libtool install step directly.
      installPhase = ''
        runHook preInstall
  
        mkdir -p "$out/lib"
        ./libtool --mode=install install -c libsqlite3odbc.la "$out/lib"
        for module in libsqlite3_mod_*.la; do
          # The pattern stays unexpanded when the build produced no modules.
          [ -e "$module" ] || continue
          ./libtool --mode=install install -c "$module" "$out/lib"
        done
        rm -f "$out"/lib/*.la
  
        runHook postInstall

~/Downloads
❯ 
```
nocomment
