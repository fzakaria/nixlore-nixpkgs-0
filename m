From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hovercraft: migrate to by-name
Date: Thu, 17 Jul 2025 14:43:56 +0000
Message-ID: <426119.patch.141d8595e00b@nixpkgs.nixlore.dev>
In-Reply-To: <426119@nixpkgs.nixlore.dev>
References: <426119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426119/commits/141d8595e00b201dd12fcac7c8e6efe0add525c9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hovercraft/default.nix | 53 -------------------
 pkgs/by-name/ho/hovercraft/package.nix        | 53 +++++++++++++++++++
 2 files changed, 53 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/misc/hovercraft/default.nix
 create mode 100644 pkgs/by-name/ho/hovercraft/package.nix

diff --git a/pkgs/applications/misc/hovercraft/default.nix b/pkgs/applications/misc/hovercraft/default.nix
deleted file mode 100644
index a9c882443d0f..000000000000
--- a/pkgs/applications/misc/hovercraft/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  isPy3k,
-  fetchFromGitHub,
-  manuel,
-  setuptools,
-  docutils,
-  lxml,
-  svg-path,
-  pygments,
-  watchdog,
-  fetchpatch,
-}:
-
-buildPythonApplication rec {
-  pname = "hovercraft";
-  version = "2.7";
-  format = "setuptools";
-  disabled = !isPy3k;
-
-  src = fetchFromGitHub {
-    owner = "regebro";
-    repo = "hovercraft";
-    rev = version;
-    sha256 = "0k0gjlqjz424rymcfdjpj6a71ppblfls5f8y2hd800d1as4im8az";
-  };
-
-  nativeCheckInputs = [ manuel ];
-  propagatedBuildInputs = [
-    setuptools
-    docutils
-    lxml
-    svg-path
-    pygments
-    watchdog
-  ];
-  patches = [
-    (fetchpatch {
-      name = "fix tests with pygments 2.14";
-      url = "https://sources.debian.org/data/main/h/hovercraft/2.7-5/debian/patches/0003-Fix-tests-with-pygments-2.14.patch";
-      sha256 = "sha256-qz4Kp4MxlS3KPKRB5/VESCI++66U9q6cjQ0cHy3QjTc=";
-    })
-  ];
-
-  meta = with lib; {
-    description = "Makes impress.js presentations from reStructuredText";
-    mainProgram = "hovercraft";
-    homepage = "https://github.com/regebro/hovercraft";
-    license = licenses.mit;
-    maintainers = with maintainers; [ makefu ];
-  };
-}
diff --git a/pkgs/by-name/ho/hovercraft/package.nix b/pkgs/by-name/ho/hovercraft/package.nix
new file mode 100644
index 000000000000..a9c882443d0f
--- /dev/null
+++ b/pkgs/by-name/ho/hovercraft/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonApplication,
+  isPy3k,
+  fetchFromGitHub,
+  manuel,
+  setuptools,
+  docutils,
+  lxml,
+  svg-path,
+  pygments,
+  watchdog,
+  fetchpatch,
+}:
+
+buildPythonApplication rec {
+  pname = "hovercraft";
+  version = "2.7";
+  format = "setuptools";
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "regebro";
+    repo = "hovercraft";
+    rev = version;
+    sha256 = "0k0gjlqjz424rymcfdjpj6a71ppblfls5f8y2hd800d1as4im8az";
+  };
+
+  nativeCheckInputs = [ manuel ];
+  propagatedBuildInputs = [
+    setuptools
+    docutils
+    lxml
+    svg-path
+    pygments
+    watchdog
+  ];
+  patches = [
+    (fetchpatch {
+      name = "fix tests with pygments 2.14";
+      url = "https://sources.debian.org/data/main/h/hovercraft/2.7-5/debian/patches/0003-Fix-tests-with-pygments-2.14.patch";
+      sha256 = "sha256-qz4Kp4MxlS3KPKRB5/VESCI++66U9q6cjQ0cHy3QjTc=";
+    })
+  ];
+
+  meta = with lib; {
+    description = "Makes impress.js presentations from reStructuredText";
+    mainProgram = "hovercraft";
+    homepage = "https://github.com/regebro/hovercraft";
+    license = licenses.mit;
+    maintainers = with maintainers; [ makefu ];
+  };
+}
