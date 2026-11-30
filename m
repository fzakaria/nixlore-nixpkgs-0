From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libretro.gearsystem: fix update script
Date: Mon, 30 Nov 2026 16:36:32 +0000
Message-ID: <595658.patch.f305f0a2aca7@nixpkgs.nixlore.dev>
In-Reply-To: <595658@nixpkgs.nixlore.dev>
References: <595658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595658/commits/f305f0a2aca72301207290aec5fec80cf2385441
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../li/libretroPackages/cores/gearsystem.nix      | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
index be372173d161..65a72f613b37 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
@@ -3,16 +3,17 @@
   fetchFromGitHub,
   gitMinimal,
   mkLibretroCore,
+  nix-update-script,
 }:
 
-mkLibretroCore {
+mkLibretroCore (finalAttrs: {
   core = "gearsystem";
   version = "3.9.12";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "gearsystem";
-    tag = "3.9.12";
+    tag = finalAttrs.version;
     hash = "sha256-KMPhP8VHqDIGVTzmLo0a5HM84Wlef41whiXR3S9YQ0M=";
   };
 
@@ -26,10 +27,18 @@ mkLibretroCore {
     chmod -R u+w ../../src ../shared/dependencies
   '';
 
+  # Old releases are tagged gearsystem-<version>
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Sega Master System, Game Gear, and SG-1000 emulator core for libretro";
     homepage = "https://github.com/drhelius/gearsystem";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ kaistarkk ];
   };
-}
+})
