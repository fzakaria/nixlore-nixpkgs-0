From: "Ayush Pramanik" <ayushpramanik399@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ankiAddons.image-occlusion-enhanced: init at version 1.4.0
Date: Mon, 08 Dec 2025 22:25:49 +0000
Message-ID: <469111.patch.a09e9b770291@nixpkgs.nixlore.dev>
In-Reply-To: <469111@nixpkgs.nixlore.dev>
References: <469111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469111/commits/a09e9b7702916be449a03e15f88c523a0ab2a02c
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 .../image-occlusion-enhanced/default.nix      | 27 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/image-occlusion-enhanced/default.nix

diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index d0ca4190fc44..f278cc2f612d 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -8,6 +8,8 @@
 
   anki-quizlet-importer-extended = callPackage ./anki-quizlet-importer-extended { };
 
+  image-occlusion-enhanced = callPackage ./image-occlusion-enhanced { };
+
   local-audio-yomichan = callPackage ./local-audio-yomichan { };
 
   passfail2 = callPackage ./passfail2 { };
diff --git a/pkgs/by-name/an/anki/addons/image-occlusion-enhanced/default.nix b/pkgs/by-name/an/anki/addons/image-occlusion-enhanced/default.nix
new file mode 100644
index 000000000000..290236b13810
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/image-occlusion-enhanced/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "image-occlusion-enhanced";
+  version = "1.4.0";
+  src = fetchFromGitHub {
+    owner = "glutanimate";
+    repo = "image-occlusion-enhanced";
+    sparseCheckout = [ "src/image_occlusion_enhanced" ];
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YR1hicBDb08J+1Qc+SDiJDXLo5FzLqCQGeVe7brbPME=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/src/image_occlusion_enhanced";
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = ''
+      Adds extra features for creating image-based cloze-deletions
+    '';
+    homepage = "https://github.com/glutanimate/image-occlusion-enhanced";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ dastarruer ];
+  };
+})
