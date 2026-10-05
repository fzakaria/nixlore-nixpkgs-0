From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openshot-qt: identify Wayland windows with desktop entry
Date: Mon, 05 Oct 2026 11:51:51 +0000
Message-ID: <570485.patch.bd88ea105403@nixpkgs.nixlore.dev>
In-Reply-To: <570485@nixpkgs.nixlore.dev>
References: <570485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570485/commits/bd88ea105403c273c338b2562fab5207ee0c579f
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use QGuiApplication.setDesktopFileName so the compositor associates the running Python application with the OpenShot name and icon.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/op/openshot-qt/fix-wayland-app-id.patch | 12 ++++++++++++
 pkgs/by-name/op/openshot-qt/package.nix              |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/op/openshot-qt/fix-wayland-app-id.patch

diff --git a/pkgs/by-name/op/openshot-qt/fix-wayland-app-id.patch b/pkgs/by-name/op/openshot-qt/fix-wayland-app-id.patch
new file mode 100644
index 000000000000..67a6d83334c0
--- /dev/null
+++ b/pkgs/by-name/op/openshot-qt/fix-wayland-app-id.patch
@@ -0,0 +1,12 @@
+diff --git a/src/launch.py b/src/launch.py
+--- a/src/launch.py
++++ b/src/launch.py
+@@ -228,7 +228,7 @@ def main():
+     app.setApplicationVersion(info.VERSION)
+     try:
+         # Qt 5.7+ only
+-        app.setDesktopFile("org.openshot.OpenShot")
++        app.setDesktopFileName("org.openshot.OpenShot")
+     except AttributeError:
+         pass
+ 
diff --git a/pkgs/by-name/op/openshot-qt/package.nix b/pkgs/by-name/op/openshot-qt/package.nix
index ec06322c6cc7..82cef8eba034 100644
--- a/pkgs/by-name/op/openshot-qt/package.nix
+++ b/pkgs/by-name/op/openshot-qt/package.nix
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   patches = [
     ./recover-invalid-export-settings.patch
+    ./fix-wayland-app-id.patch
   ];
 
   outputs = [ "out" ]; # "lib" can't be split
