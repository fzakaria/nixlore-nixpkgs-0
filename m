From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-image-reaction: init at 1.3
Date: Mon, 15 Dec 2025 13:22:27 +0000
Message-ID: <471024.patch.1c90e132ed86@nixpkgs.nixlore.dev>
In-Reply-To: <471024@nixpkgs.nixlore.dev>
References: <471024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471024/commits/1c90e132ed86fbed2370188305771115afd0dd9b
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Deepseek V4 Flash 0731
---
 .../video/obs-studio/plugins/default.nix      |  2 ++
 .../plugins/obs-image-reaction/default.nix    | 32 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index fed1c01e922e..e804fc70e4bf 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -48,6 +48,8 @@
 
   obs-hyperion = qt6Packages.callPackage ./obs-hyperion/default.nix { };
 
+  obs-image-reaction = callPackage ./obs-image-reaction/default.nix { };
+
   obs-livesplit-one = callPackage ./obs-livesplit-one { };
 
   obs-markdown = callPackage ./obs-markdown.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix
new file mode 100644
index 000000000000..8dcafb522a62
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-image-reaction/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  obs-studio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-image-reaction";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "scaledteam";
+    repo = "obs-image-reaction";
+    tag = finalAttrs.version;
+    sha256 = "sha256-mC1B8tveHx35pfbAcOlosB8YKaBVg87MjXbr79sf7+k=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  meta = {
+    description = "OBS Studio plugin for adding an image that reacts to a sound source";
+    homepage = "https://github.com/scaledteam/obs-image-reaction";
+    license = with lib.licenses; [
+      gpl2
+    ];
+    maintainers = [ lib.maintainers.codebam ];
+    inherit (obs-studio.meta) platforms;
+  };
+})
