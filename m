From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ams: fix use tag version
Date: Tue, 14 Jul 2026 17:02:43 +0000
Message-ID: <541876.patch.5b7e95237eed@nixpkgs.nixlore.dev>
In-Reply-To: <541876@nixpkgs.nixlore.dev>
References: <541876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541876/commits/5b7e95237eedff71f5ea3949eaa6f7585c1e7329
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ams/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/ams/package.nix b/pkgs/by-name/am/ams/package.nix
index 12770a24f392..7439111a50f8 100644
--- a/pkgs/by-name/am/ams/package.nix
+++ b/pkgs/by-name/am/ams/package.nix
@@ -12,14 +12,14 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ams";
-  version = "unstable-2019-04-27";
+  version = "220";
 
   src = fetchgit {
     url = "https://git.code.sf.net/p/alsamodular/ams.git";
     sha256 = "0qdyz5llpa94f3qx1xi1mz97vl5jyrj1mqff28p5g9i5rxbbk8z9";
-    rev = "3250bbcfea331c4fcb9845305eebded80054973d";
+    tag = "Release-${finalAttrs.version}";
   };
 
   nativeBuildInputs = [
@@ -48,4 +48,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ sjfloat ];
   };
-}
+})
