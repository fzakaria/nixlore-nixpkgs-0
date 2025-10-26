From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.scene_presets: Build frontend asset
Date: Sun, 26 Oct 2025 08:51:58 +0000
Message-ID: <455757.patch.f2c4f4597270@nixpkgs.nixlore.dev>
In-Reply-To: <455757@nixpkgs.nixlore.dev>
References: <455757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455757/commits/f2c4f45972709ec33144b324707a4c5231bbd2a7
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/scene_presets/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix b/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix
index 9fc48a0a5b5e..96a63b8ddb50 100644
--- a/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix
@@ -2,7 +2,10 @@
   lib,
   fetchFromGitHub,
   buildHomeAssistantComponent,
+  fetchNpmDeps,
   nix-update-script,
+  nodejs,
+  npmHooks,
 }:
 
 buildHomeAssistantComponent rec {
@@ -17,7 +20,21 @@ buildHomeAssistantComponent rec {
     hash = "sha256-ESu7+65IeXYZLLqlkRlJA7+Ggo+X+YoWcpmMQiNzOTM=";
   };
 
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    hash = "sha256-whBM/Z6ib8YNP3BgpJgU2O9ruxovUI84E5/ZbpHK26Y=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    npmHooks.npmBuildHook
+  ];
+
+  npmBuildScript = "build";
+
   postInstall = ''
+    # Create custom presets directory to satisfy Python set-up code
     mkdir -p "$out/custom_components/scene_presets/userdata/custom/assets"
   '';
 
