From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedroid: set `-std=gnu17` to fix `gcc-15` build
Date: Fri, 30 Jan 2026 22:32:26 +0000
Message-ID: <485487.patch.3638bf86745b@nixpkgs.nixlore.dev>
In-Reply-To: <485487@nixpkgs.nixlore.dev>
References: <485487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485487/commits/3638bf86745b9913da01fab14f1e9d6071660941
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as
https://hydra.nixos.org/build/319903242:

    struct.h:40:14: error: 'bool' cannot be defined via 'typedef'
       40 | typedef char bool;
          |              ^~~~
---
 pkgs/by-name/fr/freedroid/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/freedroid/package.nix b/pkgs/by-name/fr/freedroid/package.nix
index 14b1da25bcba..e07476a0d96c 100644
--- a/pkgs/by-name/fr/freedroid/package.nix
+++ b/pkgs/by-name/fr/freedroid/package.nix
@@ -47,6 +47,9 @@ stdenv.mkDerivation rec {
     touch NEWS
   '';
 
+  # DOes not build on -std=c23 due to `bool` collision.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   postInstall = ''
     mkdir -p $out/share/icons/hicolor/32x32/apps
     convert graphics/paraicon.bmp $out/share/icons/hicolor/32x32/apps/freedroid.png
