From: "marcg" <marcgrec@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ankiAddons.crowdanki: init at 0.9.6
Date: Sat, 26 Sep 2026 09:38:54 +0000
Message-ID: <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
In-Reply-To: <567116@nixpkgs.nixlore.dev>
References: <567116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567116/commits/55e8f55a0ceee05963596009eb6483be34c29390
X-GitHub-Login: marcg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude.ai), Claude Opus 5.5
---
 .../an/anki/addons/crowdanki/default.nix      | 52 +++++++++++++++++++
 pkgs/by-name/an/anki/addons/default.nix       |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/crowdanki/default.nix

diff --git a/pkgs/by-name/an/anki/addons/crowdanki/default.nix b/pkgs/by-name/an/anki/addons/crowdanki/default.nix
new file mode 100644
index 000000000000..186b7d7e6d5a
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/crowdanki/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  anki,
+  anki-utils,
+  fetchFromGitHub,
+}:
+let
+  pythonEnv = anki.python.withPackages (
+    ps: with ps; [
+      cached-property
+      dulwich
+      pyfunctional
+      pygtrie
+      pyyaml
+    ]
+  );
+in
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "crowdanki";
+  version = "0.9.6";
+
+  src = fetchFromGitHub {
+    owner = "stvad";
+    repo = "crowdanki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j6yucnZF/Q04+KFGX3+FGs9DojAx0Xc50055f/eprqU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/crowd_anki";
+
+  preInstall = "ln -s ${pythonEnv}/${anki.python.sitePackages} dist";
+
+  meta = {
+    description = "Facilitate cooperation on creation of Anki notes and decks";
+    longDescription = ''
+      This add-on must have its snapshot_path configured.
+
+      Example:
+
+      ```nix
+      pkgs.ankiAddons.crowdanki.withConfig {
+        config = {
+          snapshot_path = "/home/user/.local/share/crowdanki";
+        };
+      }
+      ```
+    '';
+    homepage = "https://github.com/stvad/crowdanki";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marcg03 ];
+  };
+})
diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index 7645d7a9967a..68cda18fc101 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -12,6 +12,8 @@
 
   anki-quizlet-importer-extended = callPackage ./anki-quizlet-importer-extended { };
 
+  crowdanki = callPackage ./crowdanki { };
+
   fsrs4anki-helper = callPackage ./fsrs4anki-helper { };
 
   image-occlusion-enhanced = callPackage ./image-occlusion-enhanced { };
