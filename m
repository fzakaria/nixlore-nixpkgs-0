From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Tue, 09 Sep 2025 23:53:40 +0000
Message-ID: <435249.c3272673578@nixpkgs.nixlore.dev>
In-Reply-To: <435249@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#issuecomment-3272673578
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After messing around with the tests some more, it seems like the highest number of tests actually pass with
```nix
nativeCheckInputs = [
    # required for all requires_python suite tests
    (python3.withPackages (ps: [ ps.pyyaml ]))
    # test "common/66 vcstag"
    gitMinimal
    # test "common/44 pkgconfig-gen"
    pkg-config
    # test "frameworks/6 gettext"
    gettext
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    # test "frameworks/7 gnome"
    glib
    libselinux
    libsepol
    libsysprof-capture
    pcre2
    util-linuxMinimal
  ]
  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
    # tests "nasm/*"
    nasm
  ];
```

I'd expect `glib` to be enough for the `frameworks/7 gnome` test but for some reason the `Requires.private` from pkg-config arent found by the muon tests. So I needed to explicitly add all the private deps in nativeCheckInputs as well.

Some notes about everything that's still marked as skipped:
- `common/126 generated llvm ir`:
skipped, requires llvm stdenv. runs on macOS.
- `common/147 simd`:
  skipped with `warn importing unimplemented module 'unstable-simd'`.
- `common/156 config tool variable`:
  skipped, requires `llvm`.
- `common/184 openmp`:
  skipped - I don't know enough about this library to know how to fix it, if that's even desired.
- `common/221 zlib`: 
  skipped on Linux, runs on macOS.
- `common/230 external project`
  skipped with `warn importing unimplemented module 'unstable-external_project'`
- `common/272 unity`:
  skipped, as muon doesn't support unity builds AFAICT.
- python tests:
	- `python/2 extmodule`
	- `python/3 cpython`
	- `python/4 custom target depends extmodule`
	-  `python/6 failing subproject`
	- `python/8 different python versions`
	- `python/9 extmodule limited api`
	- `python/10 extmodule limited api disabled`
skipped. even when `python3` with the respective `withPackages` is present, we get `error unimplemented`.
