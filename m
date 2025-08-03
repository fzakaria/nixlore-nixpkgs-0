From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.eaf-airshare: init at 0-unstable-2023-07-11
Date: Sun, 03 Aug 2025 13:28:32 +0000
Message-ID: <430639.patch.51a2268242b6@nixpkgs.nixlore.dev>
In-Reply-To: <430639@nixpkgs.nixlore.dev>
References: <430639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430639/commits/51a2268242b62cc0a5989bc03ef1381323120369
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/eaf-airshare/package.nix  | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix
new file mode 100644
index 000000000000..9160cf770e39
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix
@@ -0,0 +1,48 @@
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
+  pname = "eaf-airshare";
+  version = "0-unstable-2023-07-11";
+
+  src = fetchFromGitHub {
+    owner = "emacs-eaf";
+    repo = "eaf-airshare";
+    rev = "71b4507ad5724babcf34da941a53c5a94bf7666a";
+    hash = "sha256-jpODlbg/luuCuDOayBqhVCF3vXww2FolYLniykeZr6E=";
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
+      ps:
+      with ps;
+      [
+        qrcode
+      ]
+      ++ ps.qrcode.optional-dependencies.pil;
+    eafOtherDeps = [ ];
+  };
+
+  meta = {
+    description = "Share text by qr-code in Emacs";
+    homepage = "https://github.com/emacs-eaf/eaf-airshare";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      thattemperature
+    ];
+  };
+
+}
