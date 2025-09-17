From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pidginPackages.purple-vk-plugin: drop
Date: Wed, 17 Sep 2025 06:14:52 +0000
Message-ID: <443669.patch.9f1c1d700044@nixpkgs.nixlore.dev>
In-Reply-To: <443669@nixpkgs.nixlore.dev>
References: <443669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443669/commits/9f1c1d700044e7f5244c228d7b480af290ddb181
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin/pidgin-plugins/default.nix         |  3 +-
 .../purple-vk-plugin/default.nix              | 41 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 3 files changed, 2 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-vk-plugin/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
index 7736684e5225..5356d189112e 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
@@ -50,8 +50,6 @@ lib.makeScope newScope (
 
     purple-slack = callPackage ./purple-slack { };
 
-    purple-vk-plugin = callPackage ./purple-vk-plugin { };
-
     purple-xmpp-http-upload = callPackage ./purple-xmpp-http-upload { };
 
     tdlib-purple = callPackage ./tdlib-purple { };
@@ -64,5 +62,6 @@ lib.makeScope newScope (
     pidgin-mra = throw "'pidginPackages.pidgin-mra' has been removed since mail.ru agent service has stopped functioning in 2024.";
     purple-facebook = throw "'pidginPackages.purple-facebook' has been removed as it is unmaintained and doesn't support e2ee enforced by facebook.";
     pidgin-opensteamworks = throw "'pidginPackages.pidgin-opensteamworks' has been removed as it is unmaintained and no longer works with Steam.";
+    purple-vk-plugin = throw "'pidginPackages.purple-vk-plugin' has been removed as upstream repository was deleted and no active forks are found.";
   }
 )
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-vk-plugin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-vk-plugin/default.nix
deleted file mode 100644
index ad3ad0d088a5..000000000000
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-vk-plugin/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchhg,
-  pidgin,
-  cmake,
-  libxml2,
-}:
-
-let
-  version = "40ddb6d";
-in
-stdenv.mkDerivation {
-  pname = "purple-vk-plugin";
-  inherit version;
-
-  src = fetchhg {
-    url = "https://bitbucket.org/olegoandreev/purple-vk-plugin";
-    rev = version;
-    sha256 = "02p57fgx8ml00cbrb4f280ak2802svz80836dzk9f1zwm1bcr2qc";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    pidgin
-    libxml2
-  ];
-
-  preConfigure = ''
-    sed -i -e 's|DESTINATION.*PURPLE_PLUGIN_DIR}|DESTINATION lib/purple-2|' CMakeLists.txt
-  '';
-
-  cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT=1" ];
-
-  meta = {
-    homepage = "https://bitbucket.org/olegoandreev/purple-vk-plugin";
-    description = "Vk (russian social network) plugin for Pidgin / libpurple";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a2ad31dbad30..0eb069218f0b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2103,6 +2103,7 @@ mapAliases {
   purple-signald = throw "'purple-signald' has been removed due to lack of upstream maintenance"; # Added 2025-05-17
   purple-matrix = throw "'purple-matrix' has been unmaintained since April 2022, so it was removed."; # Added 2025-09-01
   purple-hangouts = throw "'purple-hangouts' has been removed as Hangouts Classic is obsolete and migrated to Google Chat."; # Added 2025-09-17
+  purple-vk-plugin = throw "'purple-vk-plugin' has been removed as upstream repository was deleted and no active forks are found."; # Added 2025-09-17
   pwndbg = throw "'pwndbg' has been removed due to dependency version incompatibilities that are infeasible to maintain in nixpkgs. Use the downstream flake that pwndbg provides instead: https://github.com/pwndbg/pwndbg"; # Added 2025-02-09
   pxlib = throw "pxlib has been removed due to failing to build and lack of upstream maintenance"; # Added 2025-04-28
   pxview = throw "pxview has been removed due to failing to build and lack of upstream maintenance"; # Added 2025-04-28
@@ -2768,7 +2769,6 @@ mapAliases {
     purple-mm-sms
     purple-plugin-pack
     purple-slack
-    purple-vk-plugin
     purple-xmpp-http-upload
     tdlib-purple
     ;
