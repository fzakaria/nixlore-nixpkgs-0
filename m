From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.ajt-card-management: 25.10.14.0 -> 26.2.21.0
Date: Wed, 29 Jul 2026 16:52:55 +0000
Message-ID: <547147.patch.a4f172781ef0@nixpkgs.nixlore.dev>
In-Reply-To: <547147@nixpkgs.nixlore.dev>
References: <547147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547147/commits/a4f172781ef0dd9d27b963efccf1512ce11c06d8
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../addons/ajt-card-management/default.nix    | 26 ++++++-------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
index 5b585b54ad75..8f6030b05695 100644
--- a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
+++ b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
@@ -6,24 +6,14 @@
 
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "ajt-card-management";
-  version = "25.10.14.0";
-  src =
-    (fetchFromGitHub {
-      owner = "Ajatt-Tools";
-      repo = "learn-now-button";
-      rev = "v${finalAttrs.version}";
-      hash = "sha256-ebGMrEfDV9ZWtrV2AjiaNd7WMeNBHlaOBE2xL1x0nWs=";
-      fetchSubmodules = true;
-    })
-    # HACK: remove when https://github.com/Ajatt-Tools/learn-now-button/pull/9 is released
-    .overrideAttrs
-      (oldAttrs: {
-        env = oldAttrs.env or { } // {
-          GIT_CONFIG_COUNT = 1;
-          GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-          GIT_CONFIG_VALUE_0 = "git@github.com:";
-        };
-      });
+  version = "26.2.21.0";
+  src = fetchFromGitHub {
+    owner = "Ajatt-Tools";
+    repo = "learn-now-button";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-9PLEEE9M+4LQX5xI7R/xORvykq9qf0k+Eo2UG71e1iM=";
+    fetchSubmodules = true;
+  };
   sourceRoot = "${finalAttrs.src.name}/card_management";
   meta = {
     description = "Reset, Learn, and Grade cards from the card browser";
