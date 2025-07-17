From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.eaf-pdf-viewer: init at 0-unstable-2025-07-26
Date: Thu, 17 Jul 2025 17:31:52 +0000
Message-ID: <426156.patch.23070e248404@nixpkgs.nixlore.dev>
In-Reply-To: <426156@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156/commits/23070e248404204fb30eed3a83219044c130fce5
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../eaf-pdf-viewer/package.nix                | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pdf-viewer/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pdf-viewer/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pdf-viewer/package.nix
new file mode 100644
index 000000000000..152a573fef87
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pdf-viewer/package.nix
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
+  pname = "eaf-pdf-viewer";
+  version = "0-unstable-2025-07-26";
+
+  src = fetchFromGitHub {
+    owner = "emacs-eaf";
+    repo = "eaf-pdf-viewer";
+    rev = "ff08a6b48faac2d231fb1cfe968cec7e41bbeb98";
+    hash = "sha256-7JAWgCECHnMGPH9GM8pi9lDzR+B4T6xgYQCor032zbM=";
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
+        packaging
+        pymupdf
+      ];
+    eafOtherDeps = [ ];
+  };
+
+  meta = {
+    description = "Fastest PDF Viewer in Emacs";
+    homepage = "https://github.com/emacs-eaf/eaf-pdf-viewer";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      thattemperature
+    ];
+  };
+
+}
