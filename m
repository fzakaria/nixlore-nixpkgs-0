From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-stroke-glow-shadow: modernize
Date: Wed, 02 Dec 2026 22:19:28 +0000
Message-ID: <596831.patch.b363c8eac277@nixpkgs.nixlore.dev>
In-Reply-To: <596831@nixpkgs.nixlore.dev>
References: <596831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596831/commits/b363c8eac2776af809d91403bc3d02b3adad57d3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/obs-stroke-glow-shadow.nix      | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
index f3b5048465b8..003a4755f22e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
@@ -6,14 +6,17 @@
   obs-studio,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-stroke-glow-shadow";
   version = "1.6.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "FiniteSingularity";
     repo = "obs-stroke-glow-shadow";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-h0AYCN0BhOi2jtmFXAMdarl/D55I4sR/mlVip9NgeJ4=";
   };
 
@@ -23,8 +26,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "OBS plugin to provide efficient Stroke, Glow, and Shadow effects on masked sources";
     homepage = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow";
+    changelog = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ flexiondotorg ];
     license = lib.licenses.gpl2Only;
     inherit (obs-studio.meta) platforms;
   };
-}
+})
