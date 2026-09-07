From: "alvv-z" <77728785+alvv-z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail: enable ayatana appindicator backend in the notification plugin
Date: Mon, 07 Sep 2026 20:19:01 +0000
Message-ID: <561013.patch.8be55fd4f738@nixpkgs.nixlore.dev>
In-Reply-To: <561013@nixpkgs.nixlore.dev>
References: <561013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561013/commits/8be55fd4f738eb6081c93f5282bd1a364933f935
X-GitHub-Login: alvv-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claws-mail/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index ec458e47c380..f078c748baf5 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -65,6 +65,7 @@
   enablePluginManageSieve ? true,
   enablePluginNewMail ? true,
   enablePluginNotification ? (enablePluginNotificationDialogs || enablePluginNotificationSounds),
+  libayatana-appindicator,
   libcanberra-gtk3,
   libnotify,
   enablePluginPdfViewer ? enablePluginPdf,
@@ -206,7 +207,11 @@ let
     {
       flags = [ "notification-plugin" ];
       enabled = enablePluginNotification;
-      deps = [ libnotify ] ++ [ libcanberra-gtk3 ];
+      deps = [
+        libayatana-appindicator
+        libcanberra-gtk3
+        libnotify
+      ];
     }
     {
       flags = [ "pdf_viewer-plugin" ];
