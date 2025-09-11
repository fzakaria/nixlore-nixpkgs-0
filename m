From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] catch: drop
Date: Thu, 11 Sep 2025 16:39:22 +0000
Message-ID: <442086.patch.44be276939f3@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/44be276939f3b5a27cd0ce3d88ff8162b82ff7ff
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

require:
- https://github.com/NixOS/nixpkgs/pull/431558
- https://github.com/NixOS/nixpkgs/pull/435496
---
 pkgs/by-name/ca/catch/package.nix | 49 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/ca/catch/package.nix

diff --git a/pkgs/by-name/ca/catch/package.nix b/pkgs/by-name/ca/catch/package.nix
deleted file mode 100644
index 96bb28887d19..000000000000
--- a/pkgs/by-name/ca/catch/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "catch";
-  version = "1.12.2";
-
-  src = fetchFromGitHub {
-    owner = "catchorg";
-    repo = "Catch";
-    rev = "v${version}";
-    sha256 = "1gdp5wm8khn02g2miz381llw3191k7309qj8s3jd6sasj01rhf23";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  cmakeFlags = [ "-DUSE_CPP14=ON" ];
-
-  patches = [
-    # https://github.com/catchorg/Catch2/pull/2151
-    (fetchpatch {
-      url = "https://github.com/catchorg/Catch2/commit/bb6d08323f23a39eb65dd86671e68f4f5d3f2d6c.patch";
-      sha256 = "1vhbzx84nrhhf9zlbl6h5zmg3r5w5v833ihlswsysb9wp2i4isc5";
-    })
-
-    # Fix glibc-2.34 build
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/catch1/raw/23276476148a657e7a45ade547f858cbf965a33a/f/catch1-sigstksz.patch";
-      sha256 = "sha256-XSsI3iDEZCUSbozlYWC0y/LZ7qr/5zwACpn1jHKD0yU=";
-    })
-  ];
-
-  doCheck = true;
-  checkTarget = "test";
-
-  meta = with lib; {
-    description = "Multi-paradigm automated test framework for C++ and Objective-C (and, maybe, C)";
-    homepage = "http://catch-lib.net";
-    license = licenses.boost;
-    maintainers = with maintainers; [
-      edwtjo
-    ];
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c0a8bebea550..c11f33d871cb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -575,6 +575,7 @@ mapAliases {
   callPackage_i686 = pkgsi686Linux.callPackage;
   cargo-asm = throw "'cargo-asm' has been removed due to lack of upstream maintenance. Consider 'cargo-show-asm' as an alternative.";
   cask = emacs.pkgs.cask; # Added 2022-11-12
+  catch = throw "catch has been removed. Please upgrade to catch2 or catch2_3"; # Added 2025-08-21
   catcli = throw "catcli has been superseded by gocatcli"; # Added 2025-04-19
   canonicalize-jars-hook = stripJavaArchivesHook; # Added 2024-03-17
   cargo-deps = throw "cargo-deps has been removed as the repository is deleted"; # Added 2024-04-09
