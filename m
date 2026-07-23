From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pinecone-plugin-interface: drop
Date: Thu, 23 Jul 2026 02:55:20 +0000
Message-ID: <544751.patch.c9b84ce04dbb@nixpkgs.nixlore.dev>
In-Reply-To: <544751@nixpkgs.nixlore.dev>
References: <544751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544751/commits/c9b84ce04dbb80f3e1361ad73d281043a73743cf
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pinecone-plugin-interface/default.nix     | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pinecone-plugin-interface/default.nix

diff --git a/pkgs/development/python-modules/pinecone-plugin-interface/default.nix b/pkgs/development/python-modules/pinecone-plugin-interface/default.nix
deleted file mode 100644
index 69ad39d108fd..000000000000
--- a/pkgs/development/python-modules/pinecone-plugin-interface/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  buildPythonPackage,
-  lib,
-  fetchPypi,
-  poetry-core,
-}:
-
-buildPythonPackage rec {
-  pname = "pinecone-plugin-interface";
-  version = "0.0.7";
-
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "pinecone_plugin_interface";
-    inherit version;
-    hash = "sha256-uOZnXkGEczOqE5I8xE2qP4VnbXFXMkaC3BZAWIqYKEY=";
-  };
-
-  build-system = [
-    poetry-core
-  ];
-
-  meta = {
-    homepage = "https://www.pinecone.io/";
-    maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    description = "Plugin interface for the Pinecone python client";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4f5b8e5894fd..1c705127d6ce 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -440,6 +440,7 @@ mapAliases {
   pillow-avif-plugin = throw "'pillow-avif-plugin' has been removed because 'pillow' has native avif support since 11.3"; # added 2025-11-26
   pinecone-client = warnAlias "'pinecone-client' has been renamed to 'pinecone'" pinecone; # added 2026-07-22
   pinecone-plugin-assistant = throw "'pinecone-plugin-assistant' has been integrated into 'pinecone-client'"; # Added 2026-07-22
+  pinecone-plugin-interface = throw "'pinecone-plugin-interface' has been removed because the plugin discovery system was retired in 'pinecone-client' 9"; # Added 2026-07-22
   pizzapi = throw "pizzapi was removed because it no longer works"; # added 2025-12-03
   pkuseg = throw "'pkuseg' has been removed because it was not supported on newer versions of Python"; # added 2026-01-20
   ploomber-extension = throw "'ploomber-extension' has been removed since the upstream repo was archived"; # added 2026-02-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 64a9cf413c4d..774843645a69 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13199,8 +13199,6 @@ self: super: with self; {
 
   pinecone = callPackage ../development/python-modules/pinecone { };
 
-  pinecone-plugin-interface = callPackage ../development/python-modules/pinecone-plugin-interface { };
-
   ping3 = callPackage ../development/python-modules/ping3 { };
 
   pingouin = callPackage ../development/python-modules/pingouin { };
