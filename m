From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.virtualjaguar: 0-unstable-2026-05-09 -> 3.12.0
Date: Thu, 12 Nov 2026 13:16:19 +0000
Message-ID: <587195.patch.ea07ac760e66@nixpkgs.nixlore.dev>
In-Reply-To: <587195@nixpkgs.nixlore.dev>
References: <587195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587195/commits/ea07ac760e66a1a59708358f6a808e06dd9d0694
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/libretro/virtualjaguar-libretro/releases/tag/v3.12.0

Upstream now publishes tagged releases, so package those and use
gitUpdater to follow them. The build now runs helper scripts with
/usr/bin/env shebangs, so patch them.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../libretroPackages/cores/virtualjaguar.nix   | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix b/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
index 642318609d7b..537af3b3cc3b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
@@ -1,24 +1,32 @@
 {
   lib,
   fetchFromGitHub,
+  gitUpdater,
   mkLibretroCore,
 }:
-mkLibretroCore {
+mkLibretroCore (finalAttrs: {
   core = "virtualjaguar";
-  version = "0-unstable-2026-05-09";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "virtualjaguar-libretro";
-    rev = "18828045f76a803206ebffc9b8d57842287b7552";
-    hash = "sha256-lHQsApSoZNvyTp6D3lOBHyLCQ321cirUVXZRHXvIdP4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UaRk6BxjtMEoygyor1SwzCAhtMSz3GullKvvSqGztJw=";
   };
 
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
   makefile = "Makefile";
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = {
     description = "Port of VirtualJaguar to libretro";
     homepage = "https://github.com/libretro/virtualjaguar-libretro";
+    changelog = "https://github.com/libretro/virtualjaguar-libretro/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
   };
-}
+})
