From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] discord: add tests for installing client mods
Date: Sun, 28 Sep 2025 20:00:31 +0000
Message-ID: <446990.patch.a259f0f1214b@nixpkgs.nixlore.dev>
In-Reply-To: <446990@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990/commits/a259f0f1214bbda9731dd69978ab9272adc99665
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../instant-messengers/discord/darwin.nix        | 16 ++++++++++++++++
 .../instant-messengers/discord/default.nix       | 12 ++++++++++++
 .../instant-messengers/discord/linux.nix         | 16 ++++++++++++++++
 3 files changed, 44 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
index f4ebf4537ded..876036b12a33 100644
--- a/pkgs/applications/networking/instant-messengers/discord/darwin.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
@@ -6,6 +6,7 @@
   stdenv,
   binaryName,
   desktopName,
+  self,
   lib,
   undmg,
   makeWrapper,
@@ -116,5 +117,20 @@ stdenv.mkDerivation {
         lib.optionalString (!stdenv.buildPlatform.isDarwin) "pkgsCross.aarch64-darwin."
       }${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
     '';
+
+    tests = {
+      withVencord = self.override {
+        withVencord = true;
+      };
+      withEquicord = self.override {
+        withEquicord = true;
+      };
+      withMoonlight = self.override {
+        withMoonlight = true;
+      };
+      withOpenASAR = self.override {
+        withOpenASAR = true;
+      };
+    };
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index e911bde0a25b..e26a9819eccb 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -3,6 +3,10 @@
   fetchurl,
   lib,
   stdenv,
+  discord,
+  discord-ptb,
+  discord-canary,
+  discord-development,
 }:
 let
   variants = rec {
@@ -18,6 +22,7 @@ let
         branch = "stable";
         binaryName = desktopName;
         desktopName = "Discord";
+        self = discord;
       };
       discord-ptb = rec {
         version = "0.0.161";
@@ -30,6 +35,7 @@ let
         branch = "ptb";
         binaryName = "DiscordPTB";
         desktopName = "Discord PTB";
+        self = discord-ptb;
       };
       discord-canary = rec {
         version = "0.0.761";
@@ -42,6 +48,7 @@ let
         branch = "canary";
         binaryName = "DiscordCanary";
         desktopName = "Discord Canary";
+        self = discord-canary;
       };
       discord-development = rec {
         version = "0.0.89";
@@ -54,6 +61,7 @@ let
         branch = "development";
         binaryName = "DiscordDevelopment";
         desktopName = "Discord Development";
+        self = discord-development;
       };
     };
     x86_64-darwin = {
@@ -68,6 +76,7 @@ let
         branch = "stable";
         binaryName = desktopName;
         desktopName = "Discord";
+        self = discord;
       };
       discord-ptb = rec {
         version = "0.0.192";
@@ -80,6 +89,7 @@ let
         branch = "ptb";
         binaryName = desktopName;
         desktopName = "Discord PTB";
+        self = discord-ptb;
       };
       discord-canary = rec {
         version = "0.0.867";
@@ -92,6 +102,7 @@ let
         branch = "canary";
         binaryName = desktopName;
         desktopName = "Discord Canary";
+        self = discord-canary;
       };
       discord-development = rec {
         version = "0.0.100";
@@ -104,6 +115,7 @@ let
         branch = "development";
         binaryName = desktopName;
         desktopName = "Discord Development";
+        self = discord-development;
       };
     };
 
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 4a5cee9613e0..fe876a5154f6 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -5,6 +5,7 @@
   meta,
   binaryName,
   desktopName,
+  self,
   autoPatchelfHook,
   makeDesktopItem,
   lib,
@@ -260,5 +261,20 @@ stdenv.mkDerivation (finalAttrs: {
       version=$(echo $url | grep -oP '/\K(\d+\.){2}\d+')
       update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
     '';
+
+    tests = {
+      withVencord = self.override {
+        withVencord = true;
+      };
+      withEquicord = self.override {
+        withEquicord = true;
+      };
+      withMoonlight = self.override {
+        withMoonlight = true;
+      };
+      withOpenASAR = self.override {
+        withOpenASAR = true;
+      };
+    };
   };
 })
