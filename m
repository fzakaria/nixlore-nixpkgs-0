From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.anki-button-colours: init at 2.1.1
Date: Sat, 02 Aug 2025 04:06:36 +0000
Message-ID: <430284.patch.6ccd594e9ba6@nixpkgs.nixlore.dev>
In-Reply-To: <430284@nixpkgs.nixlore.dev>
References: <430284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430284/commits/6ccd594e9ba69490f06ce24efbd9ce963d2136bd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../addons/anki-button-colours/default.nix    | 27 +++++++++++++++++++
 pkgs/games/anki/addons/default.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/games/anki/addons/anki-button-colours/default.nix

diff --git a/pkgs/games/anki/addons/anki-button-colours/default.nix b/pkgs/games/anki/addons/anki-button-colours/default.nix
new file mode 100644
index 000000000000..47b7af857094
--- /dev/null
+++ b/pkgs/games/anki/addons/anki-button-colours/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "anki-button-colours";
+  version = "2.1.1";
+  src = fetchFromGitHub {
+    owner = "teaqu";
+    repo = "anki-button-colours";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PI2Whtm5/q/X4cnFyANjFQtErOXqdDTSBWPXJjlyTj8=";
+  };
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Button colours for Anki";
+    homepage = "https://ankiweb.net/shared/info/2494384865";
+    downloadPage = "https://github.com/teaqu/anki-button-colours";
+    changelog = "https://github.com/teaqu/anki-button-colours/tree/v${finalAttrs.version}";
+    # No license file, but it can be assumed to be AGPL3 based on
+    # https://ankiweb.net/account/terms.
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
index d602b1ea877e..f73e81605a49 100644
--- a/pkgs/games/anki/addons/default.nix
+++ b/pkgs/games/anki/addons/default.nix
@@ -4,6 +4,8 @@
 {
   adjust-sound-volume = callPackage ./adjust-sound-volume { };
 
+  anki-button-colours = callPackage ./anki-button-colours { };
+
   anki-connect = callPackage ./anki-connect { };
 
   local-audio-yomichan = callPackage ./local-audio-yomichan { };
