From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.eaf-pyqterminal: init at 0-unstable-2025-05-05
Date: Sun, 03 Aug 2025 13:51:52 +0000
Message-ID: <430645.patch.d002177cd337@nixpkgs.nixlore.dev>
In-Reply-To: <430645@nixpkgs.nixlore.dev>
References: <430645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430645/commits/d002177cd33765d25eee9f3dd72c08af160039cc
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../eaf-pyqterminal/package.nix               | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pyqterminal/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pyqterminal/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pyqterminal/package.nix
new file mode 100644
index 000000000000..0a2c88784518
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pyqterminal/package.nix
@@ -0,0 +1,46 @@
+{
+  # Basic
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  # Updater
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+
+  pname = "eaf-pyqterminal";
+  version = "0-unstable-2025-05-05";
+
+  src = fetchFromGitHub {
+    owner = "mumu-lhl";
+    repo = "eaf-pyqterminal";
+    rev = "db947f136660adc4c3883b332f4465af82e4c9da";
+    hash = "sha256-0BH29XvBzJPgJBFSKHiKSLo/dpj5rixg7+u+LDpB5+U=";
+  };
+
+  files = ''
+    ("*.el"
+     "*.py")
+  '';
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+    eafPythonDeps =
+      ps: with ps; [
+        pyte
+        psutil
+      ];
+    eafOtherDeps = [ ];
+  };
+
+  meta = {
+    description = "Terminal written in PyQt6 for the EAF";
+    homepage = "https://github.com/mumu-lhl/eaf-pyqterminal";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      thattemperature
+    ];
+  };
+
+}
