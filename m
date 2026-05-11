From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/43] sumorobot-manager: migrate to by-name
Date: Mon, 11 May 2026 22:15:47 +0000
Message-ID: <519173.patch.ede7b5152428@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/ede7b51524283e46dc709247ddde2b8d8db5d0d3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotics/sumorobot-manager/default.nix    | 60 -------------------
 pkgs/by-name/su/sumorobot-manager/package.nix | 58 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 58 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/science/robotics/sumorobot-manager/default.nix
 create mode 100644 pkgs/by-name/su/sumorobot-manager/package.nix

diff --git a/pkgs/applications/science/robotics/sumorobot-manager/default.nix b/pkgs/applications/science/robotics/sumorobot-manager/default.nix
deleted file mode 100644
index 64539e3f8aee..000000000000
--- a/pkgs/applications/science/robotics/sumorobot-manager/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  python,
-  qt5,
-  fetchFromGitHub,
-  wrapPython,
-  pyqt5,
-  pyserial,
-  dos2unix,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sumorobot-manager";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "robokoding";
-    repo = "sumorobot-manager";
-    rev = "v${version}";
-    sha256 = "07snhwmqqp52vdgr66vx50zxx0nmpmns5cdjgh50hzlhji2z1fl9";
-  };
-
-  buildInputs = [ python ];
-  pythonPath = [
-    pyqt5.dev
-    pyserial
-  ];
-
-  nativeBuildInputs = [
-    wrapPython
-    qt5.wrapQtAppsHook
-    dos2unix
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/opt/sumorobot-manager
-    cp -r main.py lib res $out/opt/sumorobot-manager
-    chmod -R 644 $out/opt/sumorobot-manager/lib/*
-    mkdir $out/bin
-    dos2unix $out/opt/sumorobot-manager/main.py
-    makeQtWrapper $out/opt/sumorobot-manager/main.py $out/bin/sumorobot-manager \
-      --chdir "$out/opt/sumorobot-manager"
-  '';
-
-  preFixup = ''
-    patchShebangs $out/opt/sumorobot-manager/main.py
-    wrapPythonProgramsIn "$out/opt" "''${pythonPath[*]}"
-  '';
-
-  meta = {
-    description = "Desktop App for managing SumoRobots";
-    mainProgram = "sumorobot-manager";
-    homepage = "https://www.robokoding.com/kits/sumorobot/sumomanager/";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/su/sumorobot-manager/package.nix b/pkgs/by-name/su/sumorobot-manager/package.nix
new file mode 100644
index 000000000000..7dc74a8e1649
--- /dev/null
+++ b/pkgs/by-name/su/sumorobot-manager/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  python3,
+  qt5,
+  fetchFromGitHub,
+  python3Packages,
+  dos2unix,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sumorobot-manager";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "robokoding";
+    repo = "sumorobot-manager";
+    rev = "v${version}";
+    sha256 = "07snhwmqqp52vdgr66vx50zxx0nmpmns5cdjgh50hzlhji2z1fl9";
+  };
+
+  buildInputs = [ python3 ];
+  pythonPath = [
+    python3Packages.pyqt5.dev
+    python3Packages.pyserial
+  ];
+
+  nativeBuildInputs = [
+    python3Packages.wrapPython
+    qt5.wrapQtAppsHook
+    dos2unix
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/opt/sumorobot-manager
+    cp -r main.py lib res $out/opt/sumorobot-manager
+    chmod -R 644 $out/opt/sumorobot-manager/lib/*
+    mkdir $out/bin
+    dos2unix $out/opt/sumorobot-manager/main.py
+    makeQtWrapper $out/opt/sumorobot-manager/main.py $out/bin/sumorobot-manager \
+      --chdir "$out/opt/sumorobot-manager"
+  '';
+
+  preFixup = ''
+    patchShebangs $out/opt/sumorobot-manager/main.py
+    wrapPythonProgramsIn "$out/opt" "''${pythonPath[*]}"
+  '';
+
+  meta = {
+    description = "Desktop App for managing SumoRobots";
+    mainProgram = "sumorobot-manager";
+    homepage = "https://www.robokoding.com/kits/sumorobot/sumomanager/";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae1f6c5dce38..669ec606e400 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3247,10 +3247,6 @@ with pkgs;
 
   subsurface = libsForQt5.callPackage ../applications/misc/subsurface { };
 
-  sumorobot-manager =
-    python3Packages.callPackage ../applications/science/robotics/sumorobot-manager
-      { };
-
   sslscan = callPackage ../tools/security/sslscan {
     openssl = openssl.override { withZlib = true; };
   };
