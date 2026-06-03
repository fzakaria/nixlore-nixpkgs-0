From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tup: add runHook to configurePhase
Date: Wed, 03 Jun 2026 10:33:42 +0000
Message-ID: <527507.patch.ff9bbc194a3b@nixpkgs.nixlore.dev>
In-Reply-To: <527507@nixpkgs.nixlore.dev>
References: <527507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527507/commits/ff9bbc194a3b59dbf6045dc93e19088f79803b48
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tup/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
index 4e13a8682398..0b845600a385 100644
--- a/pkgs/by-name/tu/tup/package.nix
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configurePhase = ''
+    runHook preConfigure
+
     substituteInPlace  src/tup/link.sh --replace-fail '`git describe' '`echo ${finalAttrs.version}'
 
     for path in Tupfile build.sh src/tup/server/Tupfile ; do
@@ -65,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     CONFIG_AR=${stdenv.cc.targetPrefix}ar
     CONFIG_TUP_USE_SYSTEM_SQLITE=y
     EOF
+
+    runHook postConfigure
   '';
 
   # Regular tup builds require fusermount to have suid, which nix cannot
