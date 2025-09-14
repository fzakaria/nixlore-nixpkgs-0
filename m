From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jemalloc: use final attrs
Date: Sun, 14 Sep 2025 21:07:16 +0000
Message-ID: <443000.patch.bf99e6e1a76c@nixpkgs.nixlore.dev>
In-Reply-To: <443000@nixpkgs.nixlore.dev>
References: <443000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443000/commits/bf99e6e1a76c0af58d117dbc264440a811dda889
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jemalloc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index f034f51d5878..b50693ff0f26 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -15,7 +15,7 @@
   disableInitExecTls ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jemalloc";
   version = "5.3.0-unstable-2025-09-12";
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   configureScript = "./autogen.sh";
 
   configureFlags = [
-    "--with-version=${lib.versions.majorMinor version}.0-0-g${src.rev}"
+    "--with-version=${lib.versions.majorMinor finalAttrs.version}.0-0-g${finalAttrs.src.rev}"
     "--with-lg-vaddr=${with stdenv.hostPlatform; toString (if isILP32 then 32 else parsed.cpu.bits)}"
   ]
   # see the comment on stripPrefix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   # jemalloc is unable to correctly detect transparent hugepage support on
   # ARM (https://github.com/jemalloc/jemalloc/issues/526), and the default
   # kernel ARMv6/7 kernel does not enable it, so we explicitly disable support
-  ++ lib.optionals (stdenv.hostPlatform.isAarch32 && lib.versionOlder version "5") [
+  ++ lib.optionals (stdenv.hostPlatform.isAarch32 && lib.versionOlder finalAttrs.version "5") [
     "--disable-thp"
     "je_cv_thp=no"
   ]
@@ -95,4 +95,4 @@ stdenv.mkDerivation rec {
     license = licenses.bsd2;
     platforms = platforms.all;
   };
-}
+})
