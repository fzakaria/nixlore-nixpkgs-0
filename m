From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 14:36:09 +0000
Message-ID: <515614.c4431589171@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4431589171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the changes against branch `master` on platforms `x86_64-linux` and `aarch64-darwin` and the output paths contents look good to me:

```
/nix/store/kswwbayl4b1356q0kbgg9fcbwpwym9fb-libfyaml-0.9.6-dev
├── include
│   ├── libfyaml
│   │   ├── libfyaml-align.h
│   │   ├── libfyaml-allocator.h
│   │   ├── libfyaml-atomics.h
│   │   ├── libfyaml-blake3.h
│   │   ├── libfyaml-composer.h
│   │   ├── libfyaml-core.h
│   │   ├── libfyaml-docbuild.h
│   │   ├── libfyaml-dociter.h
│   │   ├── libfyaml-endian.h
│   │   ├── libfyaml-path-exec.h
│   │   ├── libfyaml-thread.h
│   │   ├── libfyaml-util.h
│   │   └── libfyaml-vlsize.h
│   └── libfyaml.h
├── lib
│   └── pkgconfig
│       └── libfyaml.pc
└── nix-support
    └── propagated-build-inputs
/nix/store/wjqha2i6q3pdcf3825kaik876vgsa7ww-libfyaml-0.9.6-bin
└── bin
    ├── fy-compose -> fy-tool
    ├── fy-dump -> fy-tool
    ├── fy-filter -> fy-tool
    ├── fy-join -> fy-tool
    ├── fy-testsuite -> fy-tool
    ├── fy-tool
    └── fy-ypath -> fy-tool
/nix/store/xxyrkcqizxqssdn5npchg9j7r5c3hil3-libfyaml-0.9.6-man
└── share
    └── man
        ├── man1
        │   ├── fy-compose.1.gz -> fy-tool.1.gz
        │   ├── fy-dump.1.gz -> fy-tool.1.gz
        │   ├── fy-filter.1.gz -> fy-tool.1.gz
        │   ├── fy-join.1.gz -> fy-tool.1.gz
        │   ├── fy-testsuite.1.gz -> fy-tool.1.gz
        │   ├── fy-tool.1.gz
        │   └── fy-ypath.1.gz -> fy-tool.1.gz
        └── man3
            ├── libfyaml.3.gz
            ├── libfyaml-core.3.gz
            └── libfyaml-misc.3.gz
/nix/store/m4apqjjirg1mk42qzw77w95pijx79lg3-libfyaml-0.9.6
└── lib
    ├── libfyaml.la
    ├── libfyaml.so -> libfyaml.so.0.0.0
    ├── libfyaml.so.0 -> libfyaml.so.0.0.0
    └── libfyaml.so.0.0.0

15 directories, 37 files
```

In particular, `x86_64-linux`'s `libfyaml.pc`:

```pkgconfig
prefix=/nix/store/m4apqjjirg1mk42qzw77w95pijx79lg3-libfyaml-0.9.6
exec_prefix=${prefix}
libdir=/nix/store/m4apqjjirg1mk42qzw77w95pijx79lg3-libfyaml-0.9.6/lib
includedir=/nix/store/kswwbayl4b1356q0kbgg9fcbwpwym9fb-libfyaml-0.9.6-dev/include

Name: libfyaml
Description: Fancy YAML 1.3 parser library
Version: 0.9.6
Libs: -L${libdir}  -lpthread   -lm -lfyaml
Cflags: -I${includedir}
```

And `aarch64-darwin`'s:

```
prefix=/nix/store/0p1galgw69vnbv2svmfacfrj200wys8g-libfyaml-0.9.6
exec_prefix=${prefix}
libdir=/nix/store/0p1galgw69vnbv2svmfacfrj200wys8g-libfyaml-0.9.6/lib
includedir=/nix/store/ksg5gbrrsjpvikykdsidxjxj7l04597c-libfyaml-0.9.6-dev/include

Name: libfyaml
Description: Fancy YAML 1.3 parser library
Version: 0.9.6
Libs: -L${libdir}      -lfyaml
Cflags: -I${includedir}  -D_THREAD_SAFE -pthread
```
