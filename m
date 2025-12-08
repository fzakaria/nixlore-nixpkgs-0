From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.YAMLSyck: fix build with gcc15
Date: Mon, 08 Dec 2025 07:34:28 +0000
Message-ID: <468898.patch.8b97a646a58a@nixpkgs.nixlore.dev>
In-Reply-To: <468898@nixpkgs.nixlore.dev>
References: <468898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468898/commits/8b97a646a58a46ca284f02174f903ea703909527
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add "-std=gnu17" to `env.NIX_CFLAGS_COMPILE`

Upstream issue:
https://www.github.com/cpan-authors/YAML-Syck/issues/61

There is a PR with proposed patch:
https://www.github.com/cpan-authors/YAML-Syck/pull/64
alpine uses it:
https://gitlab.alpinelinux.org/alpine/aports/-/commit/7dab2a77194967a52df82378c817f686d32056a7

Other distros settled on "-std=gnu17":
https://gitlab.archlinux.org/archlinux/packaging/packages/perl-yaml-syck/-/commit/9355df2bddfdda80963a629d750d0dbc1c1d8aa8
https://src.fedoraproject.org/rpms/perl-YAML-Syck/c/5fb93f7185d99ad738c985a944191ceb89368a82

Fixes build failure with gcc15:
```
emitter.c:161:9: error: too many arguments to function 'st_foreach';
expected 0, have 3
  161 |         st_foreach( e->anchors, syck_st_free_anchors, 0 );
      |         ^~~~~~~~~~  ~~~~~~~~~~
In file included from syck.h:36,
                 from emitter.c:15:
syck_st.h:35:6: note: declared here
   35 | void st_foreach(), st_add_direct(), st_free_table(), st_cleanup_safe();
      |      ^~~~~~~~~~
emitter.c:162:9: error: too many arguments to function 'st_free_table';
expected 0, have 1
  162 |         st_free_table( e->anchors );
      |         ^~~~~~~~~~~~~  ~~~~~~~~~~
syck_st.h:35:37: note: declared here
   35 | void st_foreach(), st_add_direct(), st_free_table(), st_cleanup_safe();
      |                                     ^~~~~~~~~~~~~
emitter.c:400:9: error: too many arguments to function 'st_lookup';
expected 0, have 3
  400 |         st_lookup( e->markers, n, (st_data_t *)&oid ) &&
      |         ^~~~~~~~~  ~~~~~~~~~~
syck_st.h:34:18: note: declared here
   34 | int st_insert(), st_lookup();
      |                  ^~~~~~~~~
```
---
 pkgs/top-level/perl-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8e4dc42ba21a..b248465bcc0c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39082,6 +39082,8 @@ with self;
       url = "mirror://cpan/authors/id/T/TO/TODDR/YAML-Syck-1.34.tar.gz";
       hash = "sha256-zJFWzK69p5jr/i8xthnoBld/hg7RcEJi8X/608bjQVk=";
     };
+    # Fix build with gcc15
+    env.NIX_CFLAGS_COMPILE = "-std=gnu17";
     meta = {
       description = "Fast, lightweight YAML loader and dumper";
       homepage = "https://github.com/toddr/YAML-Syck";
