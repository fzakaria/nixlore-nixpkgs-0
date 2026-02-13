From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluej: add darwin support
Date: Fri, 13 Feb 2026 02:54:16 +0000
Message-ID: <489990.patch.a694c197d0fe@nixpkgs.nixlore.dev>
In-Reply-To: <489990@nixpkgs.nixlore.dev>
References: <489990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489990/commits/a694c197d0fe3d23f3e44d6f6cf2fecc5eec27ae
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluej/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
index 925c1508555e..88bbdef9e5df 100644
--- a/pkgs/by-name/bl/bluej/package.nix
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -15,10 +15,14 @@
   nix-update-script,
 }:
 let
-  openjdk = openjdk21.override {
-    enableJavaFX = true;
-    openjfx_jdk = openjfx21.override { withWebKit = true; };
-  };
+  openjdk = openjdk21.override (
+    {
+      enableJavaFX = true;
+    }
+    // lib.optionalAttrs stdenv.isLinux {
+      openjfx_jdk = openjfx21.override { withWebKit = true; };
+    }
+  );
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluej";
@@ -103,8 +107,11 @@ stdenv.mkDerivation (finalAttrs: {
       classpathException20
     ];
     mainProgram = "bluej";
-    maintainers = with lib.maintainers; [ weirdrock ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      weirdrock
+      eveeifyeve # Darwin
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 
 })
