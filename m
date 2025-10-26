From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Sun, 26 Oct 2025 02:20:18 +0000
Message-ID: <455261.c3447945868@nixpkgs.nixlore.dev>
In-Reply-To: <455261@nixpkgs.nixlore.dev>
References: <455261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455261#issuecomment-3447945868
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by the lib3mf pkg-config files containing errors:
```
$ cat /nix/store/ng6895jrmpjpfxj934j1y6mh7lsv74rg-lib3mf-2.4.1-dev/lib/pkgconfig/lib3mf.pc
prefix=/nix/store/7b1xbx3hk6yzbldkrsxk0b4ms096a4n9-lib3mf-2.4.1
exec_prefix=/nix/store/7b1xbx3hk6yzbldkrsxk0b4ms096a4n9-lib3mf-2.4.1
libdir=/nix/store/7b1xbx3hk6yzbldkrsxk0b4ms096a4n9-lib3mf-2.4.1/lib
includedir=/nix/store/ng6895jrmpjpfxj934j1y6mh7lsv74rg-lib3mf-2.4.1-dev//build/source/build/include/lib3mf

Name: lib3mf
Description: An implementation of the 3D Manufacturing Format file standard
Version: 2.4.1

Requires:
Libs: -L${libdir} -l3mf -lzip -lz
Cflags: -I${includedir}
```

The `includedir` line here is all wrong.
