From: "Ayush Pramanik" <ayushpramanik399@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.auto-sync: init at version 1.1.2-unstable-2023-11-20
Date: Sun, 25 Jan 2026 22:25:20 +0000
Message-ID: <483786.patch.5408d06232e3@nixpkgs.nixlore.dev>
In-Reply-To: <483786@nixpkgs.nixlore.dev>
References: <483786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483786/commits/5408d06232e39d95c96a074875ab312a42fb3757
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/anki/addons/auto-sync/default.nix      | 25 +++++++++++++++++++
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/auto-sync/default.nix

diff --git a/pkgs/by-name/an/anki/addons/auto-sync/default.nix b/pkgs/by-name/an/anki/addons/auto-sync/default.nix
new file mode 100644
index 000000000000..8e19a502846a
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/auto-sync/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "auto-sync";
+  version = "1.1.2-unstable-2023-11-20";
+  src = fetchFromGitHub {
+    owner = "Robin-Haupt-1";
+    repo = "Auto-Sync-Anki-Addon";
+    rev = "30d09d8b48c97cd66ef68ae73815b1cb29bcbc55";
+    hash = "sha256-dBEWyHLN6lwWEsrKULYnACqexjVsvZUpXWOLJy9vwkA=";
+  };
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = ''
+      Auto-sync your collection while Anki is idle
+    '';
+    homepage = "https://github.com/Robin-Haupt-1/Auto-Sync-Anki-Addon";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dastarruer ];
+  };
+})
diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index f278cc2f612d..1100abc20cfa 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -8,6 +8,8 @@
 
   anki-quizlet-importer-extended = callPackage ./anki-quizlet-importer-extended { };
 
+  auto-sync = callPackage ./auto-sync { };
+
   image-occlusion-enhanced = callPackage ./image-occlusion-enhanced { };
 
   local-audio-yomichan = callPackage ./local-audio-yomichan { };
