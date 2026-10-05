From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openshot-qt: recover invalid saved export selections
Date: Mon, 05 Oct 2026 11:51:50 +0000
Message-ID: <570485.patch.658013bcf3d3@nixpkgs.nixlore.dev>
In-Reply-To: <570485@nixpkgs.nixlore.dev>
References: <570485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570485/commits/658013bcf3d3d321a09075e896172a7fc241fa23
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep initialized export defaults when a project saved empty target, profile, or quality selections during a missing-plugin failure.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/op/openshot-qt/package.nix       |  4 ++++
 .../recover-invalid-export-settings.patch     | 23 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/op/openshot-qt/recover-invalid-export-settings.patch

diff --git a/pkgs/by-name/op/openshot-qt/package.nix b/pkgs/by-name/op/openshot-qt/package.nix
index 89d627001947..ec06322c6cc7 100644
--- a/pkgs/by-name/op/openshot-qt/package.nix
+++ b/pkgs/by-name/op/openshot-qt/package.nix
@@ -20,6 +20,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
   format = "setuptools";
 
+  patches = [
+    ./recover-invalid-export-settings.patch
+  ];
+
   outputs = [ "out" ]; # "lib" can't be split
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openshot-qt/recover-invalid-export-settings.patch b/pkgs/by-name/op/openshot-qt/recover-invalid-export-settings.patch
new file mode 100644
index 000000000000..2dbd84688d55
--- /dev/null
+++ b/pkgs/by-name/op/openshot-qt/recover-invalid-export-settings.patch
@@ -0,0 +1,23 @@
+diff --git a/src/windows/export.py b/src/windows/export.py
+--- a/src/windows/export.py
++++ b/src/windows/export.py
+@@ -1443,6 +1443,19 @@ class Export(QDialog):
+             log.info("No saved settings found.")
+             return
+ 
++        # Missing export plugins can leave projects with empty selections and
++        # invalid codec/dimension settings. Keep the initialized defaults.
++        required_selections = {
++            "cboSimpleTarget", "cboSimpleVideoProfile", "cboSimpleQuality"
++        }
++        if any(
++            setting.get("name") in required_selections
++            and setting.get("value") == -1
++            for setting in settings
++        ):
++            log.warning("Ignoring saved export settings with empty selections.")
++            return
++
+         # Iterate over the list of settings and apply them in order
+         for setting in settings:
+             widget = self.findChild(QWidget, setting['name'])
