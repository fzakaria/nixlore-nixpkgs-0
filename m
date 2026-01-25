From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix static library path in pkg-config module
Date: Sun, 25 Jan 2026 20:54:43 +0000
Message-ID: <476830.c3797222973@nixpkgs.nixlore.dev>
In-Reply-To: <476830@nixpkgs.nixlore.dev>
References: <476830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476830#issuecomment-3797222973
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks perfectly fine to me:

```sh
tree $(nix build --no-link --print-out-paths -Lf. zlib.{out,dev,static})
```

Prints:

```
/nix/store/na03q4r0gwnx39ipg3mf4vh48ywb2gjh-zlib-1.3.1
├── lib
│   ├── libz.so -> libz.so.1.3.1
│   ├── libz.so.1 -> libz.so.1.3.1
│   └── libz.so.1.3.1
└── share
    └── man
        └── man3
            └── zlib.3.gz
/nix/store/x1ahgp3wkj4542lmkijg6sdybpw2blk1-zlib-1.3.1-dev
├── include
│   ├── zconf.h
│   └── zlib.h
├── nix-support
│   └── propagated-build-inputs
└── share
    └── pkgconfig
        └── zlib.pc
/nix/store/ri4nl959pj4iys7d0k0q963a7ajwyac9-zlib-1.3.1-static
└── lib
    └── libz.a

12 directories, 9 files
```

And:

```sh
cat /nix/store/x1ahgp3wkj4542lmkijg6sdybpw2blk1-zlib-1.3.1-dev/share/pkgconfig/zlib.pc
```

Shows:

```
prefix=/nix/store/na03q4r0gwnx39ipg3mf4vh48ywb2gjh-zlib-1.3.1
exec_prefix=${prefix}
libdir=/nix/store/ri4nl959pj4iys7d0k0q963a7ajwyac9-zlib-1.3.1-static/lib
sharedlibdir=/nix/store/na03q4r0gwnx39ipg3mf4vh48ywb2gjh-zlib-1.3.1/lib
includedir=/nix/store/x1ahgp3wkj4542lmkijg6sdybpw2blk1-zlib-1.3.1-dev/include

Name: zlib
Description: zlib compression library
Version: 1.3.1

Requires:
Libs: -L${libdir} -L${sharedlibdir} -lz
Cflags: -I${includedir}
```
