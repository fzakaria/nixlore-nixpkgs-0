From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidginPackages.purple-xmpp-http-upload: drop
Date: Thu, 03 Sep 2026 06:36:36 +0000
Message-ID: <559392.patch.8e46c2c88ae3@nixpkgs.nixlore.dev>
In-Reply-To: <559392@nixpkgs.nixlore.dev>
References: <559392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559392/commits/8e46c2c88ae35dc934e3ca066007038addc43584
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream declared it unmaintained: https://github.com/Junker/purple-xmpp-http-upload/commit/940c79c05f4f713336322fa346ec9a3dc3d79271
---
 .../pidgin/pidgin-plugins/default.nix         |  3 +-
 .../purple-xmpp-http-upload/default.nix       | 38 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 3 files changed, 2 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
index 47cac9288547..3df7a5e23cf8 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
@@ -48,8 +48,6 @@ lib.makeScope newScope (
 
     purple-slack = callPackage ./purple-slack { };
 
-    purple-xmpp-http-upload = callPackage ./purple-xmpp-http-upload { };
-
   }
   // lib.optionalAttrs config.allowAliases {
     tdlib-purple = throw "'pidginPackages.tdlib-purple' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
@@ -62,5 +60,6 @@ lib.makeScope newScope (
     purple-facebook = throw "'pidginPackages.purple-facebook' has been removed as it is unmaintained and doesn't support e2ee enforced by facebook.";
     pidgin-opensteamworks = throw "'pidginPackages.pidgin-opensteamworks' has been removed as it is unmaintained and no longer works with Steam.";
     purple-vk-plugin = throw "'pidginPackages.purple-vk-plugin' has been removed as upstream repository was deleted and no active forks are found.";
+    purple-xmpp-http-upload = throw "'pidginPackages.purple-xmpp-http-upload' has been removed because it is no longer maintained upstream."; # Added 2026-09-02
   }
 )
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix
deleted file mode 100644
index 228e0d3cd537..000000000000
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pidgin,
-  glib,
-  libxml2,
-}:
-
-stdenv.mkDerivation {
-  pname = "purple-xmpp-upload";
-  version = "unstable-2021-11-04";
-
-  src = fetchFromGitHub {
-    owner = "Junker";
-    repo = "purple-xmpp-http-upload";
-    rev = "f370b4a2c474c6fe4098d929d8b7c18aeba87b6b";
-    sha256 = "0n05jybmibn44xb660p08vrrbanfsyjn17w1xm9gwl75fxxq8cdc";
-  };
-
-  buildInputs = [
-    pidgin
-    glib
-    libxml2
-  ];
-
-  installPhase = ''
-    install -Dm644 -t $out/lib/purple-2 jabber_http_file_upload.so
-  '';
-
-  meta = {
-    homepage = "https://github.com/Junker/purple-xmpp-http-upload";
-    description = "HTTP File Upload plugin for libpurple (XMPP Protocol XEP-0363)";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ emmanuelrosa ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..7e8c76013625 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2099,7 +2099,7 @@ mapAliases {
   purple-plugin-pack = throw "'purple-plugin-pack' has been renamed to/replaced by 'pidginPackages.purple-plugin-pack'"; # Converted to throw 2025-10-27
   purple-slack = throw "'purple-slack' has been renamed to/replaced by 'pidginPackages.purple-slack'"; # Converted to throw 2025-10-27
   purple-vk-plugin = throw "'purple-vk-plugin' has been removed as upstream repository was deleted and no active forks are found."; # Added 2025-09-17
-  purple-xmpp-http-upload = throw "'purple-xmpp-http-upload' has been renamed to/replaced by 'pidginPackages.purple-xmpp-http-upload'"; # Converted to throw 2025-10-27
+  purple-xmpp-http-upload = throw "'purple-xmpp-http-upload' has been removed because it is no longer maintained upstream."; # Added 2026-09-02
   pyca = throw "'pyca' was removed, because it was hard to maintain and not required by anything"; # Added 2026-07-31
   pyCA = warnAlias "'pyCA' was renamed to 'pyca'" pyca; # Added 2026-02-12
   pylint-exit = throw "'pylint-exit' was removed as it dependent on m2r which was removed."; # Added 2026-05-27
