From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.anki-code-highlighter: init at 25.07.0
Date: Sat, 02 Aug 2025 03:29:24 +0000
Message-ID: <430278.patch.706d29023023@nixpkgs.nixlore.dev>
In-Reply-To: <430278@nixpkgs.nixlore.dev>
References: <430278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430278/commits/706d29023023ddd7dbd5e69eb0f66ba2f224aa7b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../addons/anki-code-highlighter/default.nix  | 26 +++++++++++++++++++
 pkgs/games/anki/addons/default.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/games/anki/addons/anki-code-highlighter/default.nix

diff --git a/pkgs/games/anki/addons/anki-code-highlighter/default.nix b/pkgs/games/anki/addons/anki-code-highlighter/default.nix
new file mode 100644
index 000000000000..17b486dd5bfe
--- /dev/null
+++ b/pkgs/games/anki/addons/anki-code-highlighter/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "anki-code-highlighter";
+  version = "25.07.0";
+  src = fetchFromGitHub {
+    owner = "gregorias";
+    repo = "anki-code-highlighter";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-mGRW4pDCxXgeSZQAyGNr6Ghp+jUIzro07Qowve57VqA=";
+  };
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Anki plugin for code syntax highlighting";
+    homepage = "https://ankiweb.net/shared/info/112228974";
+    downloadPage = "https://github.com/gregorias/anki-code-highlighter";
+    changelog = "https://github.com/gregorias/anki-code-highlighter/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
index d602b1ea877e..84deea131413 100644
--- a/pkgs/games/anki/addons/default.nix
+++ b/pkgs/games/anki/addons/default.nix
@@ -4,6 +4,8 @@
 {
   adjust-sound-volume = callPackage ./adjust-sound-volume { };
 
+  anki-code-highlighter = callPackage ./anki-code-highlighter { };
+
   anki-connect = callPackage ./anki-connect { };
 
   local-audio-yomichan = callPackage ./local-audio-yomichan { };
