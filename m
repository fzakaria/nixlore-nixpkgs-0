From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/73] home-assistant-custom-components.powercalc: apply patch to fix home-assistant 2026.5.0 compatibility
Date: Wed, 06 May 2026 16:42:31 +0000
Message-ID: <517365.patch.56a0625c0ffb@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/56a0625c0ffb082cfc5f20d45e70099d48a194a8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/powercalc/package.nix              | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
index e51cbf410e3a..b3b4fb99e2d4 100644
--- a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
+  fetchpatch,
 
   # dependencies
   numpy,
@@ -26,6 +27,14 @@ buildHomeAssistantComponent rec {
     hash = "sha256-Tm9h6ZHByuiM9XZz3D1TZR3ISbb16l0K1Vy8sJxI4+s=";
   };
 
+  patches = [
+    # Fix compatibility with Home-Assistant 2026.5.0
+    (fetchpatch {
+      url = "https://github.com/bramstroker/homeassistant-powercalc/commit/3d5e162954c21adfd9251c4d8e21872e66680454.patch";
+      hash = "sha256-7InjKxT8gPiR2IvLbA4oZpkgPRJbQY39SF4YNPilp4k=";
+    })
+  ];
+
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
