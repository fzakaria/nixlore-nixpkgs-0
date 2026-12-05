From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.snes9x: patch CVE-2026-134856
Date: Sat, 05 Dec 2026 01:12:51 +0000
Message-ID: <597747.patch.86e7388a270e@nixpkgs.nixlore.dev>
In-Reply-To: <597747@nixpkgs.nixlore.dev>
References: <597747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597747/commits/86e7388a270eba3bcf491673fb77487fb9881268
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master updated to a newer version that includes the fix
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/applications/emulators/libretro/cores/snes9x.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/emulators/libretro/cores/snes9x.nix b/pkgs/applications/emulators/libretro/cores/snes9x.nix
index 288bf5f1acdb..9f4904e95ac0 100644
--- a/pkgs/applications/emulators/libretro/cores/snes9x.nix
+++ b/pkgs/applications/emulators/libretro/cores/snes9x.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   mkLibretroCore,
 }:
 mkLibretroCore {
@@ -14,6 +15,14 @@ mkLibretroCore {
     hash = "sha256-4tOXpK2OBY6u5NnuIq5NWT3haOp2y+4BtBlHVAzEuRE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-134856.patch";
+      url = "https://github.com/snes9xgit/snes9x/commit/9a7ccd07e162f724ad36fff54b3dc44b23f3fc8b.patch";
+      hash = "sha256-jVcJRGE4bWLmUAf/7LP0UdypgJ6kcSxfjc4PTeYJ0nw=";
+    })
+  ];
+
   makefile = "Makefile";
   preBuild = "cd libretro";
 
