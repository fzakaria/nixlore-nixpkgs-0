From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibm-plex: 0-unstable-2026-05-26 > 0-unstable-2026-07-30
Date: Thu, 30 Jul 2026 23:11:27 +0000
Message-ID: <547579.patch.0dbe3c3c96e3@nixpkgs.nixlore.dev>
In-Reply-To: <547579@nixpkgs.nixlore.dev>
References: <547579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547579/commits/0dbe3c3c96e37945c1be66f6b7af01409e057379
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/IBM/plex/releases#release-@ibm/plex-mono-variable@1.0.0
---
 pkgs/by-name/ib/ibm-plex/fonts.nix   | 7 +++++++
 pkgs/by-name/ib/ibm-plex/package.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibm-plex/fonts.nix b/pkgs/by-name/ib/ibm-plex/fonts.nix
index 9a5dd7b1748c..e04be5477272 100644
--- a/pkgs/by-name/ib/ibm-plex/fonts.nix
+++ b/pkgs/by-name/ib/ibm-plex/fonts.nix
@@ -11,6 +11,13 @@
     url = "https://github.com/IBM/plex/releases/download/%40ibm/plex-mono%402.5.0/ibm-plex-mono.zip";
     version = "2.5.0";
   };
+  mono-variable = {
+    hash = "sha256-lvgkqijKYDpUUJF/YsFHesy8I4w+qhduObzM7m3xZas=";
+    name = "IBM Plex Mono (Variable)";
+    stripRoot = false;
+    url = "https://github.com/IBM/plex/releases/download/%40ibm/plex-mono-variable%401.0.0/plex-mono-variable.zip";
+    version = "1.0.0";
+  };
   sans = {
     hash = "sha256-mK+8GGl2ugF2+fS6yd3p5NWPHHcKEJWiShDS3lihOlI=";
     name = "IBM Plex Sans";
diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index 8f3f7bbcf445..638b964e02bc 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -62,7 +62,7 @@ in
 assert lib.assertMsg (unknownFamilies == [ ]) "Unknown font(s): ${toString unknownFamilies}";
 symlinkJoin {
   pname = "ibm-plex";
-  version = "0-unstable-2026-05-26";
+  version = "0-unstable-2026-07-30";
   paths = lib.attrValues fontDerivations;
   passthru = fontDerivations // {
     updateScript = ./update.py;
