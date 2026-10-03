From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi-{wayland,gbm}: add riscv64 support
Date: Sat, 03 Oct 2026 07:45:07 +0000
Message-ID: <569697.patch.b62821cc5938@nixpkgs.nixlore.dev>
In-Reply-To: <569697@nixpkgs.nixlore.dev>
References: <569697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569697/commits/b62821cc5938e07072bf765ed550ebf6aa23aca1
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58ebdc769f81..6b44190f4840 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9474,18 +9474,33 @@ with pkgs;
 
   kodi = callPackage ../applications/video/kodi {
     ffmpeg = ffmpeg_6;
-    jre_headless = buildPackages.jdk11_headless;
+    # JDK 11 has no riscv64 port.
+    jre_headless =
+      if lib.meta.availableOn stdenv.buildPlatform jdk11_headless then
+        buildPackages.jdk11_headless
+      else
+        buildPackages.jdk17_headless;
   };
 
   kodi-wayland = callPackage ../applications/video/kodi {
     ffmpeg = ffmpeg_6;
-    jre_headless = buildPackages.jdk11_headless;
+    # JDK 11 has no riscv64 port.
+    jre_headless =
+      if lib.meta.availableOn stdenv.buildPlatform jdk11_headless then
+        buildPackages.jdk11_headless
+      else
+        buildPackages.jdk17_headless;
     waylandSupport = true;
   };
 
   kodi-gbm = callPackage ../applications/video/kodi {
     ffmpeg = ffmpeg_6;
-    jre_headless = buildPackages.jdk11_headless;
+    # JDK 11 has no riscv64 port.
+    jre_headless =
+      if lib.meta.availableOn stdenv.buildPlatform jdk11_headless then
+        buildPackages.jdk11_headless
+      else
+        buildPackages.jdk17_headless;
     gbmSupport = true;
   };
 
