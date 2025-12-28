From: "n0pl4c3" <mail@n0pl4c3.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ankiAddons.advanced-browser: init at 4.5
Date: Sun, 28 Dec 2025 21:36:20 +0000
Message-ID: <474888.patch.e11d2dec4b89@nixpkgs.nixlore.dev>
In-Reply-To: <474888@nixpkgs.nixlore.dev>
References: <474888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474888/commits/e11d2dec4b89dc7d44922e59ea56433c3f59fb8e
X-GitHub-Login: n0pl4c3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ----
 .../anki/addons/advanced-browser/default.nix  | 28 +++++++++++++++++++
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 3 files changed, 30 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/an/anki/addons/advanced-browser/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d7309c845a6..151bcd527db6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19222,12 +19222,6 @@
     githubId = 61601147;
     name = "basti n00b0ss";
   };
-  n0emis = {
-    email = "nixpkgs@n0emis.network";
-    github = "n0emis";
-    githubId = 22817873;
-    name = "Ember Keske";
-  };
   n0pl4c3 = {
     email = "mail@n0pl4c3.net";
     github = "n0pl4c3";
diff --git a/pkgs/by-name/an/anki/addons/advanced-browser/default.nix b/pkgs/by-name/an/anki/addons/advanced-browser/default.nix
new file mode 100644
index 000000000000..6b1871240da2
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/advanced-browser/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "advanced-browser";
+  version = "4.5";
+  src = fetchFromGitHub {
+    owner = "AnKing-VIP";
+    repo = "advanced-browser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oVL+Y96/d+uD8s6yjz6L7zWV2G6PgP7ZfIiEAAZR2T4=";
+  };
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Adds more sorting options to the browser";
+    longDescription = ''
+      A general overview of the functionality can be found [here](https://ankiweb.net/shared/info/874215009).
+      The options to configure this add-on can be found [here](https://github.com/AnKing-VIP/advanced-browser/blob/v${finalAttrs.version}/advancedbrowser/config.md).
+    '';
+    homepage = "https://ankiweb.net/shared/info/874215009";
+    downloadPage = "https://github.com/AnKing-VIP/advanced-browser";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ n0pl4c3 ];
+  };
+})
diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index 7aadfabde19d..7645d7a9967a 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -4,6 +4,8 @@
 {
   adjust-sound-volume = callPackage ./adjust-sound-volume { };
 
+  advanced-browser = callPackage ./advanced-browser { };
+
   ajt-card-management = callPackage ./ajt-card-management { };
 
   anki-connect = callPackage ./anki-connect { };
