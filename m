From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbjni: drop
Date: Mon, 25 Aug 2025 01:38:07 +0000
Message-ID: <436628.patch.c7b552857e82@nixpkgs.nixlore.dev>
In-Reply-To: <436628@nixpkgs.nixlore.dev>
References: <436628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436628/commits/c7b552857e82a5b106ad50719f4870f6e9a800ad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The software build has failed. It has no maintainer, and the library is not used by any other packages. Since it is difficult to maintain, it should be removed.
---
 pkgs/by-name/fb/fbjni/package.nix | 63 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/fb/fbjni/package.nix

diff --git a/pkgs/by-name/fb/fbjni/package.nix b/pkgs/by-name/fb/fbjni/package.nix
deleted file mode 100644
index 991e9531b7c5..000000000000
--- a/pkgs/by-name/fb/fbjni/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  fetchpatch,
-  jdk_headless,
-  gtest,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fbjni";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "facebookincubator";
-    repo = "fbjni";
-    rev = "v${version}";
-    sha256 = "sha256-97KqfFWtR3VJe2s0D60L3dsIDm4kMa0hpkKoZSAEoVY=";
-  };
-
-  patches = [
-    # Upstram fix for builds on GCC 13. Should be removable with next release after 0.5.1
-    (fetchpatch {
-      name = "add-cstdint-include.patch";
-      url = "https://github.com/facebookincubator/fbjni/commit/59461eff6c7881d58e958287481e1f1cd99e08d3.patch";
-      hash = "sha256-r27C+ODTCZdd1tEz3cevnNNyZlrRhq1jOzwnIYlkglM=";
-    })
-
-    # Part of https://github.com/facebookincubator/fbjni/pull/76
-    # fix cmake file installation directory
-    (fetchpatch {
-      url = "https://github.com/facebookincubator/fbjni/commit/ab02e60b5da28647bfcc864b0bb1b9a90504cdb1.patch";
-      sha256 = "sha256-/h6kosulRH/ZAU2u0zRSaNDK39jsnFt9TaSxyBllZqM=";
-    })
-
-    # install headers
-    (fetchpatch {
-      url = "https://github.com/facebookincubator/fbjni/commit/74e125caa9a815244f1e6bd08eaba57d015378b4.patch";
-      sha256 = "sha256-hQS35D69GD3ewV4zzPG+LO7jk7ncCj2CYDbLJ6SnpqE=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    jdk_headless
-  ];
-
-  buildInputs = [
-    gtest
-  ];
-
-  cmakeFlags = [
-    "-DJAVA_HOME=${jdk_headless.passthru.home}"
-  ];
-
-  meta = with lib; {
-    description = "Library designed to simplify the usage of the Java Native Interface";
-    homepage = "https://github.com/facebookincubator/fbjni";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a6ac68b11a7..6a7c9452f9d2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -864,6 +864,7 @@ mapAliases {
   faustStk = faustPhysicalModeling; # Added 2023-05-16
   fastnlo = throw "'fastnlo' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2024-10-17
   fastnlo_toolkit = fastnlo-toolkit; # Added 2024-01-03
+  fbjni = throw "fbjni has been removed, as it was broken"; # Added 2025-08-25
   fcitx5-catppuccin = catppuccin-fcitx5; # Added 2024-06-19
   fdr = throw "fdr has been removed, as it cannot be built from source and depends on Python 2.x"; # Added 2025-03-19
   inherit (luaPackages) fennel; # Added 2022-09-24
