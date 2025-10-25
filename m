From: "Chris Hodapp" <chris@hodapp.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Code review comments
Date: Sat, 25 Oct 2025 22:31:49 +0000
Message-ID: <455657.patch.f5193f22702c@nixpkgs.nixlore.dev>
In-Reply-To: <455657@nixpkgs.nixlore.dev>
References: <455657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455657/commits/f5193f22702ccb32c80a6541b9c5f149ae655440
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md |  2 --
 pkgs/by-name/re/readpe/package.nix   | 12 ++++--------
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 35400a3f44fb..c36007dad49f 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -359,8 +359,6 @@
 
 - `dragonflydb` has been updated from version 0.1.0 to version 1.34.2.
 
-- The `pev` package has been updated and renamed to `readpe` to align with the renaming of the upstream project. The names of binaries in the renamed package should be the same. A deprecated alias has been provided for compatibility.
-
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/re/readpe/package.nix b/pkgs/by-name/re/readpe/package.nix
index 3fbf78810f29..7c123efb4776 100644
--- a/pkgs/by-name/re/readpe/package.nix
+++ b/pkgs/by-name/re/readpe/package.nix
@@ -4,19 +4,15 @@
   openssl,
   fetchFromGitHub,
 }:
-let
-  version = "0.85.1";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "readpe";
-  inherit version;
+  version = "0.85.1";
 
   src = fetchFromGitHub {
     owner = "mentebinaria";
     repo = "readpe";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-e9omL/HSlzBkJSUnjw271hmXGhasZlWw9X8P8ohoRi0=";
-    fetchSubmodules = true;
   };
 
   buildInputs = [ openssl ];
@@ -34,4 +30,4 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ jeschli ];
     platforms = platforms.linux;
   };
-}
+})
