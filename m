From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] rmview: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:10 +0000
Message-ID: <456661.patch.50cfb4d97408@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/50cfb4d974080456584c9e10ded90c5ceee4da4e
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/remarkable/rmview/default.nix        | 50 -------------------
 pkgs/by-name/rm/rmview/package.nix            | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/misc/remarkable/rmview/default.nix
 create mode 100644 pkgs/by-name/rm/rmview/package.nix

diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
deleted file mode 100644
index 4cac6042d1c0..000000000000
--- a/pkgs/applications/misc/remarkable/rmview/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  wrapQtAppsHook,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "rmview";
-  version = "3.1.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bordaigorl";
-    repo = "rmview";
-    tag = "v${version}";
-    sha256 = "sha256-yae86PR/TZKApqrMP7MdS8941J9wqlKzkOnFyIhUk4o=";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    pyqt5
-    setuptools
-    wrapQtAppsHook
-  ];
-  propagatedBuildInputs = with python3Packages; [
-    pyqt5
-    paramiko
-    twisted
-    pyjwt
-    pyopenssl
-    service-identity
-    sshtunnel
-  ];
-
-  preBuild = ''
-    pyrcc5 -o src/rmview/resources.py resources.qrc
-  '';
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  meta = with lib; {
-    description = "Fast live viewer for reMarkable 1 and 2";
-    mainProgram = "rmview";
-    homepage = "https://github.com/bordaigorl/rmview";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.nickhu ];
-  };
-}
diff --git a/pkgs/by-name/rm/rmview/package.nix b/pkgs/by-name/rm/rmview/package.nix
new file mode 100644
index 000000000000..028ecc47bcee
--- /dev/null
+++ b/pkgs/by-name/rm/rmview/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  libsForQt5,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rmview";
+  version = "3.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bordaigorl";
+    repo = "rmview";
+    tag = "v${version}";
+    sha256 = "sha256-yae86PR/TZKApqrMP7MdS8941J9wqlKzkOnFyIhUk4o=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    pyqt5
+    setuptools
+    libsForQt5.wrapQtAppsHook
+  ];
+  propagatedBuildInputs = with python3Packages; [
+    pyqt5
+    paramiko
+    twisted
+    pyjwt
+    pyopenssl
+    service-identity
+    sshtunnel
+  ];
+
+  preBuild = ''
+    pyrcc5 -o src/rmview/resources.py resources.qrc
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    description = "Fast live viewer for reMarkable 1 and 2";
+    mainProgram = "rmview";
+    homepage = "https://github.com/bordaigorl/rmview";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.nickhu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bbb6f4084cc..f5e33ebd6fc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2225,8 +2225,6 @@ with pkgs;
 
   renpy = callPackage ../by-name/re/renpy/package.nix { python3 = python312; };
 
-  rmview = libsForQt5.callPackage ../applications/misc/remarkable/rmview { };
-
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
   ropgadget = with python3Packages; toPythonApplication ropgadget;
