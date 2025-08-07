From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: pkgsStatic.postgresql fails to build since #428430
Date: Thu, 07 Aug 2025 18:43:18 +0000
Message-ID: <429535.c3165344064@nixpkgs.nixlore.dev>
In-Reply-To: <429535@nixpkgs.nixlore.dev>
References: <429535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429535#issuecomment-3165344064
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly there is an even deeper problem, as with the commit in question reverted the executables are not actually linked statically:
```
aloisw@exodus ~/V/nixpkgs ((e2e057a1))> nix-build -A pkgsStatic.postgresql
/nix/store/v4skjxdpk8zxnwk5dhps1lq07d6ak870-postgresql-static-x86_64-unknown-linux-musl-17.5
aloisw@exodus ~/V/nixpkgs ((e2e057a1))> ldd /nix/store/v4skjxdpk8zxnwk5dhps1lq07d6ak870-postgresql-static-x86_64-unknown-linux-musl-17.5/bin/psql 
        linux-vdso.so.1 (0x00007f619b14e000)
        libpq.so.5 => /nix/store/31ihhhv6cjm5iyqqvs7bvbqa7p9qh5l4-postgresql-static-x86_64-unknown-linux-musl-17.5-lib/lib/libpq.so.5 (0x00007f619a800000)
        libc.so => /nix/store/yhf3iwrxa47s5rh92hh3zpyicjp7krnl-musl-static-x86_64-unknown-linux-musl-1.2.5/lib/libc.so (0x00007f619af60000)
```
