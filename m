From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] budgie-session: 0.9.1 -> 1.0.0
Date: Sun, 11 Jan 2026 04:29:01 +0000
Message-ID: <478923.patch.71e8eb24914a@nixpkgs.nixlore.dev>
In-Reply-To: <478923@nixpkgs.nixlore.dev>
References: <478923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478923/commits/71e8eb24914a365b2bf3756113d7325df9732148
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-session/compare/v0.9.1...v1.0.0
---
 pkgs/by-name/bu/budgie-session/fix-paths.patch | 4 ++--
 pkgs/by-name/bu/budgie-session/package.nix     | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-session/fix-paths.patch b/pkgs/by-name/bu/budgie-session/fix-paths.patch
index 1c011d26b549..00e4d772fa3e 100644
--- a/pkgs/by-name/bu/budgie-session/fix-paths.patch
+++ b/pkgs/by-name/bu/budgie-session/fix-paths.patch
@@ -27,9 +27,9 @@ index 327c7c7f..301ec7ee 100644
 @@ -219,7 +219,7 @@ require_dbus_session (int      argc,
          }
          new_argv[i + 2] = NULL;
-         
+ 
 -        if (!execvp ("dbus-launch", new_argv)) {
 +        if (!execvp ("@dbusLaunch@", new_argv)) {
-                 g_set_error (error, 
+                 g_set_error (error,
                               G_SPAWN_ERROR,
                               G_SPAWN_ERROR_FAILED,
diff --git a/pkgs/by-name/bu/budgie-session/package.nix b/pkgs/by-name/bu/budgie-session/package.nix
index 307d6febde4a..2aae236f1527 100644
--- a/pkgs/by-name/bu/budgie-session/package.nix
+++ b/pkgs/by-name/bu/budgie-session/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-session";
-  version = "0.9.1";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-session";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mz+Yh3NK2Tag+MWVofFFXYYXspxhmYBD6YCiuATpZSI=";
+    hash = "sha256-KBNX1jbQ2yv+5rymoB9/w5V3bRZhBdZIJoysp9cNgn4=";
   };
 
   outputs = [
