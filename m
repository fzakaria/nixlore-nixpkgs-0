From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/44] i3-swallow: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:01 +0000
Message-ID: <491803.patch.4aa9fd30ad52@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/4aa9fd30ad52b721ad4688eae5080787cd9b5de1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/swallow.nix            | 45 -------------------
 pkgs/by-name/i3/i3-swallow/package.nix        | 41 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/swallow.nix
 create mode 100644 pkgs/by-name/i3/i3-swallow/package.nix

diff --git a/pkgs/applications/window-managers/i3/swallow.nix b/pkgs/applications/window-managers/i3/swallow.nix
deleted file mode 100644
index 104e5e002810..000000000000
--- a/pkgs/applications/window-managers/i3/swallow.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  poetry-core,
-  i3ipc,
-  xlib,
-  six,
-}:
-
-buildPythonApplication {
-  pname = "i3-swallow";
-  version = "unstable-2022-02-19";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jamesofarrell";
-    repo = "i3-swallow";
-    rev = "6fbc04645c483fe733de56b56743e453693d4c78";
-    sha256 = "1l3x8mixwq4n0lnyp0wz5vijgnypamq6lqjazcd2ywl2jv8d6fif";
-  };
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  propagatedBuildInputs = [
-    i3ipc
-    xlib
-    six
-  ];
-
-  # No tests available
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/jamesofarrell/i3-swallow";
-    description = "Swallow a terminal window in i3wm";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "swallow";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/i3/i3-swallow/package.nix b/pkgs/by-name/i3/i3-swallow/package.nix
new file mode 100644
index 000000000000..567690b6237f
--- /dev/null
+++ b/pkgs/by-name/i3/i3-swallow/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "i3-swallow";
+  version = "unstable-2022-02-19";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jamesofarrell";
+    repo = "i3-swallow";
+    rev = "6fbc04645c483fe733de56b56743e453693d4c78";
+    sha256 = "1l3x8mixwq4n0lnyp0wz5vijgnypamq6lqjazcd2ywl2jv8d6fif";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.i3ipc
+    python3Packages.xlib
+    python3Packages.six
+  ];
+
+  # No tests available
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/jamesofarrell/i3-swallow";
+    description = "Swallow a terminal window in i3wm";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "swallow";
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb808e63e450..6ff9a7f5da8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9513,8 +9513,6 @@ with pkgs;
 
   i3-ratiosplit = callPackage ../applications/window-managers/i3/i3-ratiosplit.nix { };
 
-  i3-swallow = python3Packages.callPackage ../applications/window-managers/i3/swallow.nix { };
-
   i3blocks = callPackage ../applications/window-managers/i3/blocks.nix { };
 
   i3blocks-gaps = callPackage ../applications/window-managers/i3/blocks-gaps.nix { };
