From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jsvc: 1.4.1 -> 1.5.1
Date: Sun, 30 Nov 2025 00:46:54 +0000
Message-ID: <466429.patch.5d0b77e7d80c@nixpkgs.nixlore.dev>
In-Reply-To: <466429@nixpkgs.nixlore.dev>
References: <466429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466429/commits/5d0b77e7d80c148fc6369755412f0af88ac05708
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsvc/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsvc/package.nix b/pkgs/by-name/js/jsvc/package.nix
index dbc1127ca201..93676c52c643 100644
--- a/pkgs/by-name/js/jsvc/package.nix
+++ b/pkgs/by-name/js/jsvc/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jsvc";
-  version = "1.4.1";
+  version = "1.5.1";
 
   src = fetchurl {
-    url = "https://downloads.apache.org//commons/daemon/source/commons-daemon-${finalAttrs.version}-src.tar.gz";
-    sha256 = "sha256-yPsiNFbqbfDGHzxlr7So8sZt395BABYEJ7jOmLEhUTE=";
+    url = "mirror://apache/commons/daemon/source/commons-daemon-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-SPnE5jrw1zAy7vIzGrjp0+B4SwCLoufLef3XUcUgK6Y=";
   };
 
   buildInputs = [ commonsDaemon ];
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     export JAVA_HOME=${jre}
   '';
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
