From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greg: move to by-name
Date: Fri, 22 Aug 2025 04:57:44 +0000
Message-ID: <435773.patch.2ad61dbf7216@nixpkgs.nixlore.dev>
In-Reply-To: <435773@nixpkgs.nixlore.dev>
References: <435773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435773/commits/2ad61dbf72164a43ba7518ed5bcb1a7f1019b2ec
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was adding mentions of pythonPackages that were making it annoying
to remove python2 stuff.
---
 pkgs/applications/audio/greg/default.nix | 34 ------------------------
 pkgs/by-name/gr/greg/package.nix         | 31 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 ---
 3 files changed, 31 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/audio/greg/default.nix
 create mode 100644 pkgs/by-name/gr/greg/package.nix

diff --git a/pkgs/applications/audio/greg/default.nix b/pkgs/applications/audio/greg/default.nix
deleted file mode 100644
index edf739416cac..000000000000
--- a/pkgs/applications/audio/greg/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pythonPackages,
-}:
-
-with pythonPackages;
-buildPythonApplication rec {
-  pname = "greg";
-  version = "0.4.8";
-  format = "setuptools";
-
-  disabled = !isPy3k;
-
-  src = fetchFromGitHub {
-    owner = "manolomartinez";
-    repo = pname;
-    tag = "v${version}";
-    sha256 = "sha256-o4+tXVJTgT52JyJOC+Glr2cvZjbTaZL8TIsmz+A4vE4=";
-  };
-
-  propagatedBuildInputs = [
-    setuptools
-    feedparser
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/manolomartinez/greg";
-    description = "Command-line podcast aggregator";
-    mainProgram = "greg";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ edwtjo ];
-  };
-}
diff --git a/pkgs/by-name/gr/greg/package.nix b/pkgs/by-name/gr/greg/package.nix
new file mode 100644
index 000000000000..48156c79e512
--- /dev/null
+++ b/pkgs/by-name/gr/greg/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "greg";
+  version = "0.4.8";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "manolomartinez";
+    repo = pname;
+    tag = "v${version}";
+    sha256 = "sha256-o4+tXVJTgT52JyJOC+Glr2cvZjbTaZL8TIsmz+A4vE4=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    setuptools
+    feedparser
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/manolomartinez/greg";
+    description = "Command-line podcast aggregator";
+    mainProgram = "greg";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ edwtjo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3072866de458..1214bd9c6f92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2107,10 +2107,6 @@ with pkgs;
     inherit (darwin) libresolv;
   };
 
-  greg = callPackage ../applications/audio/greg {
-    pythonPackages = python3Packages;
-  };
-
   hocr-tools = with python3Packages; toPythonApplication hocr-tools;
 
   hopper = qt5.callPackage ../development/tools/analysis/hopper { };
