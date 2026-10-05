From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openshot-qt: fix native GTK file chooser crash
Date: Mon, 05 Oct 2026 11:51:48 +0000
Message-ID: <570485.patch.18dcfa7ac29a@nixpkgs.nixlore.dev>
In-Reply-To: <570485@nixpkgs.nixlore.dev>
References: <570485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570485/commits/18dcfa7ac29a4201fdf89ab7cfc84fca1ad74e29
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass the GTK wrapper arguments to the Python application wrapper so the native file chooser can find org.gtk.Settings.FileChooser.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/op/openshot-qt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openshot-qt/package.nix b/pkgs/by-name/op/openshot-qt/package.nix
index ff1bc60b15fc..9459f2552fb9 100644
--- a/pkgs/by-name/op/openshot-qt/package.nix
+++ b/pkgs/by-name/op/openshot-qt/package.nix
@@ -44,6 +44,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dontWrapGApps = true;
   dontWrapQtApps = true;
 
+  # Qt's GTK file dialog needs GTK's GSettings schemas.
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   # https://github.com/OpenShot/openshot-qt/blob/930ff919762570eaf35a879574da8f8da9f196be/src/launch.py#L86
   # imports qt_api.py from its own site-packages directory
   postFixup = ''
