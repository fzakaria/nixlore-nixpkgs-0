From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copper: remove
Date: Fri, 22 Aug 2025 12:48:12 +0000
Message-ID: <435872.patch.cdafc1530792@nixpkgs.nixlore.dev>
In-Reply-To: <435872@nixpkgs.nixlore.dev>
References: <435872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435872/commits/cdafc1530792f4f1ca0fd3d4f98c41d84e8827f8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copper/package.nix | 34 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/co/copper/package.nix

diff --git a/pkgs/by-name/co/copper/package.nix b/pkgs/by-name/co/copper/package.nix
deleted file mode 100644
index d6b24177d291..000000000000
--- a/pkgs/by-name/co/copper/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libffi,
-}:
-stdenv.mkDerivation rec {
-  pname = "copper";
-  version = "4.6";
-  src = fetchurl {
-    url = "https://tibleiz.net/download/copper-${version}-src.tar.gz";
-    sha256 = "sha256-tyxAMJp4H50eBz8gjt2O3zj5fq6nOIXKX47wql8aUUg=";
-  };
-  buildInputs = [
-    libffi
-  ];
-  postPatch = ''
-    patchShebangs .
-  '';
-  buildPhase = ''
-    make BACKEND=elf64 boot-elf64
-    make BACKEND=elf64 COPPER=stage3/copper-elf64 copper-elf64
-  '';
-  installPhase = ''
-    make BACKEND=elf64 install prefix=$out
-  '';
-  meta = with lib; {
-    description = "Simple imperative language, statically typed with type inference and genericity";
-    homepage = "https://tibleiz.net/copper/";
-    license = licenses.bsd2;
-    platforms = platforms.x86_64;
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4905caf4369d..bb86ffe4175a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -627,6 +627,7 @@ mapAliases {
   colorpicker = throw "'colorpicker' has been removed due to lack of maintenance upstream. Consider using 'xcolor', 'gcolor3', 'eyedropper' or 'gpick' instead"; # Added 2024-10-19
   colorstorm = throw "'colorstorm' has been removed because it was unmaintained in nixpkgs and upstream was rewritten."; # Added 2025-06-15
   connman-ncurses = throw "'connman-ncurses' has been removed due to lack of maintenance upstream."; # Added 2025-05-27
+  copper = throw "'copper' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   cordless = throw "'cordless' has been removed due to being archived upstream. Consider using 'discordo' instead."; # Added 2025-06-07
   coriander = throw "'coriander' has been removed because it depends on GNOME 2 libraries"; # Added 2024-06-27
   corretto19 = throw "Corretto 19 was removed as it has reached its end of life"; # Added 2024-08-01
