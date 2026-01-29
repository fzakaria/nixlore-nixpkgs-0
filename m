From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cygwin.newlib-cygwin: fix build on darwin
Date: Thu, 29 Jan 2026 20:48:31 +0000
Message-ID: <485130.patch.fe3dbed1f4f7@nixpkgs.nixlore.dev>
In-Reply-To: <485130@nixpkgs.nixlore.dev>
References: <485130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485130/commits/fe3dbed1f4f7706a81d92b2e08959470b7eb80c8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/newlib-cygwin/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
index 9869493c3be8..516498e6ec3b 100644
--- a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
@@ -142,15 +142,20 @@
           "target"
         ];
 
+        preConfigure =
+          lib.optionalString (!lib.systems.equals stdenvNoLibc.hostPlatform stdenvNoLibc.buildPlatform)
+            ''
+              configureFlagsArray+=(ac_cv_prog_CC=$CC_FOR_BUILD)
+            '';
+
         configureFlags = [
           "--disable-shared"
           "--disable-doc"
           "--enable-static"
           "--disable-dumper"
           "--with-cross-bootstrap"
-        ]
-        ++ lib.optional (stdenvNoLibc.hostPlatform != stdenvNoLibc.buildPlatform) [
-          "ac_cv_prog_CC=gcc"
+          # if gm4 or gnum4 are in PATH, they would be be preferred to nixpkgs m4
+          "M4=m4"
         ];
 
         allowedImpureDLLs = [
