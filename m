From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.anki-draw: init at v1.2.2
Date: Tue, 13 Jan 2026 15:12:50 +0000
Message-ID: <479716.patch.9ba7fd7d5354@nixpkgs.nixlore.dev>
In-Reply-To: <479716@nixpkgs.nixlore.dev>
References: <479716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479716/commits/9ba7fd7d535460ca2adb5157b36d5c2fc79c5f19
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/anki/addons/anki-draw/default.nix      | 24 +++++++++++++++++++
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/anki-draw/default.nix

diff --git a/pkgs/by-name/an/anki/addons/anki-draw/default.nix b/pkgs/by-name/an/anki/addons/anki-draw/default.nix
new file mode 100644
index 000000000000..7488ed8e9496
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/anki-draw/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "anki-draw";
+  version = "1.2.2";
+  src = fetchFromGitHub {
+    owner = "Rytisgit";
+    repo = "Anki-StylusDraw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-snLYfujXXRake0QVvEUv5nm9VSFY9CUheX1AdZpISds=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/AnkiDraw";
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Draw and write using mouse and stylus with pressure support";
+    homepage = "https://github.com/Rytisgit/Anki-StylusDraw";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ euank ];
+  };
+})
diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index f00774c2250b..78b4694ffdbd 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -8,6 +8,8 @@
 
   anki-connect = callPackage ./anki-connect { };
 
+  anki-draw = callPackage ./anki-draw { };
+
   anki-quizlet-importer-extended = callPackage ./anki-quizlet-importer-extended { };
 
   image-occlusion-enhanced = callPackage ./image-occlusion-enhanced { };
