From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ankiAddons.anki-contanki: init at 1.0
Date: Mon, 06 Apr 2026 14:37:57 +0000
Message-ID: <507286.patch.37bbf44fbebc@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286/commits/37bbf44fbebcafd445dbb4f04e68277361a3fe12
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/anki/addons/anki-contanki/config.patch | 13 ++++++++
 .../an/anki/addons/anki-contanki/default.nix  | 31 +++++++++++++++++++
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/anki-contanki/config.patch
 create mode 100644 pkgs/by-name/an/anki/addons/anki-contanki/default.nix

diff --git a/pkgs/by-name/an/anki/addons/anki-contanki/config.patch b/pkgs/by-name/an/anki/addons/anki-contanki/config.patch
new file mode 100644
index 000000000000..ef3ec977a41d
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/anki-contanki/config.patch
@@ -0,0 +1,13 @@
+diff --git i/contanki/funcs.py w/contanki/funcs.py
+index ad54c72..7fb0a2c 100644
+--- i/contanki/funcs.py
++++ w/contanki/funcs.py
+@@ -72,7 +72,7 @@ def get_config() -> dict:
+     else:
+         config.update(loaded_config)
+ 
+-    mw.addonManager.writeConfig(__name__, config)
++    # mw.addonManager.writeConfig(__name__, config)
+     return config
+ 
+ 
diff --git a/pkgs/by-name/an/anki/addons/anki-contanki/default.nix b/pkgs/by-name/an/anki/addons/anki-contanki/default.nix
new file mode 100644
index 000000000000..acb5c71dd952
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/anki-contanki/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "anki-contanki";
+  version = "1.0";
+  src = fetchFromGitHub {
+    owner = "roxgib";
+    repo = "anki-contanki";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-a8EbCQVuxJv04RVtiGUz5ypRdqFUIqK8Uqz5Zf0XkqI=";
+  };
+  patches = [ ./config.patch ];
+  patchFlags = [
+    "-p1"
+    "-d"
+    ".."
+  ];
+  sourceRoot = "${finalAttrs.src.name}/contanki";
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "An add-on for Anki which allows users to control Anki using a gamepad or other controller device.";
+    homepage = "https://github.com/roxgib/anki-contanki";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ hey2022 ];
+  };
+})
diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index 7aadfabde19d..47cefd637a8b 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -8,6 +8,8 @@
 
   anki-connect = callPackage ./anki-connect { };
 
+  anki-contanki = callPackage ./anki-contanki { };
+
   anki-quizlet-importer-extended = callPackage ./anki-quizlet-importer-extended { };
 
   fsrs4anki-helper = callPackage ./fsrs4anki-helper { };
