From: "iank" <iank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kphotoalbum: output of build is empty
Date: Sun, 19 Jul 2026 14:19:33 +0000
Message-ID: <543403.c5016059283@nixpkgs.nixlore.dev>
In-Reply-To: <543403@nixpkgs.nixlore.dev>
References: <543403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543403#issuecomment-5016059283
X-GitHub-Login: iank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it isn't building anything because cmake is not included in nativeBuildInputs:

```
kphotoalbum> Running phase: qtPreHook
kphotoalbum> Running phase: unpackPhase
kphotoalbum> unpacking source archive /nix/store/ca7q7p9miqjasan42yfzplvkikmp07cn-kphotoalbum-6.1.0.tar.xz
kphotoalbum> source root is kphotoalbum-6.1.0
kphotoalbum> setting SOURCE_DATE_EPOCH to timestamp 1759582678 of file "kphotoalbum-6.1.0/valgrind-suppression.license"
kphotoalbum> Running phase: patchPhase
kphotoalbum> Running phase: updateAutotoolsGnuConfigScriptsPhase
kphotoalbum> Running phase: configurePhase
kphotoalbum> no configure script, doing nothing
kphotoalbum> Running phase: buildPhase
kphotoalbum> no Makefile or custom buildPhase, doing nothing
kphotoalbum> Running phase: glibPreInstallPhase
kphotoalbum> Running phase: installPhase
kphotoalbum> no Makefile or custom installPhase, doing nothing
kphotoalbum> Running phase: qtOwnPathsHook
kphotoalbum> Running phase: fixupPhase
kphotoalbum> wrapping Qt applications in /nix/store/wdqh6qg8glmhazgq96li6xxv2hxgja9z-kphotoalbum-6.1.0/bin /nix/store/wdqh6qg8glmhazgq96li6xxv2hxgja9z-kphotoalbum-6.1.0/sbin /nix/store/wdqh6qg8glmhazgq96li6xxv2hxgja9z-kphotoalbum-6.1.0/libexec /nix/store/wdqh6qg8glmhazgq96li6xxv2hxgja9z-kphotoalbum-6.1.0/Applications
kphotoalbum> Running phase: postPatchMkspecs
```

After adding cmake to nativeBuildInputs:

```
$ tree result/
result/
├── bin
│   ├── kpa-backup.sh
│   ├── kpa-thumbnailtool
│   ├── kphotoalbum
│   └── open-raw.pl
├── etc
│   └── xdg
│       └── kphotoalbumrc
├── lib
│   ├── libkpabase.so
│   ├── libkpaexif.so
│   └── libkpathumbnails.so
├── nix-support
│   └── propagated-build-inputs
└── share
    ├── applications
    │   ├── org.kde.kphotoalbum.desktop
    │   ├── org.kde.kphotoalbum-import.desktop
    │   └── org.kde.kphotoalbum.open-raw.desktop
...
```
