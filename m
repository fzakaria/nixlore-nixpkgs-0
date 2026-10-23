From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] valgrind: use finalAttrs
Date: Fri, 23 Oct 2026 12:01:35 +0000
Message-ID: <577819.patch.95626540e117@nixpkgs.nixlore.dev>
In-Reply-To: <577819@nixpkgs.nixlore.dev>
References: <577819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577819/commits/95626540e1170956798556a67bfe4146e6ae6493
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 4293cfd90a51..9997597c3e11 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -10,12 +10,12 @@
   writeScript,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "valgrind";
   version = "3.27.1";
 
   src = fetchurl {
-    url = "https://sourceware.org/pub/valgrind/valgrind-${version}.tar.bz2";
+    url = "https://sourceware.org/pub/valgrind/valgrind-${finalAttrs.version}.tar.bz2";
     hash = "sha256-XViRUuuAccAv6rjOarcZ5DGh+8PisXAPVDJjKouSZNw=";
   };
 
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
       #  'Current release: <a href="/downloads/current.html#current">valgrind-3.19.0</a>'
       new_version="$(curl -s https://valgrind.org/ |
           pcre2grep -o1 'Current release: .*>valgrind-([0-9.]+)</a>')"
-      update-source-version ${pname} "$new_version"
+      update-source-version valgrind "$new_version"
     '';
   };
 
@@ -139,4 +139,4 @@ stdenv.mkDerivation rec {
     # history if you want to fix this.
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
