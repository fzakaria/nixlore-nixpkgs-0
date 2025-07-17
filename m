From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox_decrypt: migrate to by-name
Date: Thu, 17 Jul 2025 14:17:49 +0000
Message-ID: <426117.patch.647fad66e47e@nixpkgs.nixlore.dev>
In-Reply-To: <426117@nixpkgs.nixlore.dev>
References: <426117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426117/commits/647fad66e47e1bedd2c5a58945d459ff7cb97dca
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox_decrypt/package.nix   | 50 +++++++++++++++++++
 .../security/firefox_decrypt/default.nix      | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/fi/firefox_decrypt/package.nix
 delete mode 100644 pkgs/tools/security/firefox_decrypt/default.nix

diff --git a/pkgs/by-name/fi/firefox_decrypt/package.nix b/pkgs/by-name/fi/firefox_decrypt/package.nix
new file mode 100644
index 000000000000..8b4a1464b743
--- /dev/null
+++ b/pkgs/by-name/fi/firefox_decrypt/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonApplication,
+  setuptools,
+  setuptools-scm,
+  wheel,
+  nss,
+  nix-update-script,
+  stdenv,
+}:
+
+buildPythonApplication rec {
+  pname = "firefox_decrypt";
+  version = "1.1.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "unode";
+    repo = pname;
+    tag = "${version}";
+    hash = "sha256-HPjOUWusPXoSwwDvW32Uad4gFERvn79ee/WxeX6h3jY=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    (if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH")
+    ":"
+    (lib.makeLibraryPath [ nss ])
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/unode/firefox_decrypt";
+    description = "Tool to extract passwords from profiles of Mozilla Firefox and derivates";
+    mainProgram = "firefox_decrypt";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      schnusch
+      unode
+    ];
+  };
+}
diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
deleted file mode 100644
index 8b4a1464b743..000000000000
--- a/pkgs/tools/security/firefox_decrypt/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonApplication,
-  setuptools,
-  setuptools-scm,
-  wheel,
-  nss,
-  nix-update-script,
-  stdenv,
-}:
-
-buildPythonApplication rec {
-  pname = "firefox_decrypt";
-  version = "1.1.1";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "unode";
-    repo = pname;
-    tag = "${version}";
-    hash = "sha256-HPjOUWusPXoSwwDvW32Uad4gFERvn79ee/WxeX6h3jY=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-    wheel
-  ];
-
-  makeWrapperArgs = [
-    "--prefix"
-    (if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH")
-    ":"
-    (lib.makeLibraryPath [ nss ])
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    homepage = "https://github.com/unode/firefox_decrypt";
-    description = "Tool to extract passwords from profiles of Mozilla Firefox and derivates";
-    mainProgram = "firefox_decrypt";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      schnusch
-      unode
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a523101ce1ec..dd93f5cabaed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12321,8 +12321,6 @@ with pkgs;
     ];
   };
 
-  firefox_decrypt = python3Packages.callPackage ../tools/security/firefox_decrypt { };
-
   floorp-unwrapped = import ../applications/networking/browsers/floorp {
     inherit
       stdenv
