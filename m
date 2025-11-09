From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ankiAddons.ajt-card-management: init at 25.10.14.0
Date: Sun, 09 Nov 2025 01:58:59 +0000
Message-ID: <459939.patch.6369ee705f53@nixpkgs.nixlore.dev>
In-Reply-To: <459939@nixpkgs.nixlore.dev>
References: <459939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459939/commits/6369ee705f53ffad9a9381c9ed6cfbb4693deac3
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../addons/ajt-card-management/default.nix    | 45 +++++++++++++++++++
 pkgs/by-name/an/anki/addons/default.nix       |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/ajt-card-management/default.nix

diff --git a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
new file mode 100644
index 000000000000..25a3f9a65c3d
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "ajt-card-management";
+  version = "25.10.14.0";
+  src =
+    (fetchFromGitHub {
+      owner = "Ajatt-Tools";
+      repo = "learn-now-button";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-ebGMrEfDV9ZWtrV2AjiaNd7WMeNBHlaOBE2xL1x0nWs=";
+      fetchSubmodules = true;
+    })
+    # HACK: remove when https://github.com/Ajatt-Tools/learn-now-button/pull/9 is released
+    .overrideAttrs
+      (oldAttrs: {
+        env = oldAttrs.env or { } // {
+          GIT_CONFIG_COUNT = 1;
+          GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+          GIT_CONFIG_VALUE_0 = "git@github.com:";
+        };
+      });
+  sourceRoot = "${finalAttrs.src.name}/card_management";
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Reset, Learn, and Grade cards from the card browser";
+    longDescription = ''
+      Reset, Learn, and Grade cards from the card browser
+
+      This addon adds new buttons to the card browser.
+      - The Learn now button immediately puts selected new cards in the learning queue.
+      - The Grade now button lets you grade selected cards without opening Reviewer.
+      - The Reset selected cards button lets you delete scheduling and learning information from selected cards.
+    '';
+    homepage = "https://github.com/Ajatt-Tools/learn-now-button";
+    downloadPage = "https://ankiweb.net/shared/info/1021636467";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ hey2022 ];
+  };
+})
diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index d0ca4190fc44..0d7e0d7baefb 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -4,6 +4,8 @@
 {
   adjust-sound-volume = callPackage ./adjust-sound-volume { };
 
+  ajt-card-management = callPackage ./ajt-card-management { };
+
   anki-connect = callPackage ./anki-connect { };
 
   anki-quizlet-importer-extended = callPackage ./anki-quizlet-importer-extended { };
