From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/38] sumorobot-manager: migrate to by-name
Date: Mon, 15 Jun 2026 15:01:58 +0000
Message-ID: <531983.patch.9c30dc238a63@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/9c30dc238a63ec23922e56feb0426045ede74fd3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotics/sumorobot-manager/default.nix    | 58 -------------------
 pkgs/by-name/su/sumorobot-manager/package.nix | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/science/robotics/sumorobot-manager/default.nix
 create mode 100644 pkgs/by-name/su/sumorobot-manager/package.nix

diff --git a/pkgs/applications/science/robotics/sumorobot-manager/default.nix b/pkgs/applications/science/robotics/sumorobot-manager/default.nix
deleted file mode 100644
index fefee038a714..000000000000
--- a/pkgs/applications/science/robotics/sumorobot-manager/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  qt5,
-  fetchFromGitHub,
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
-  buildInputs = [ python3Packages.python ];
-
-  pythonPath = with python3Packages; [
-    pyqt5.dev
-    pyserial
-  ];
-
-  nativeBuildInputs = [
-    python3Packages.wrapPython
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
index 000000000000..fefee038a714
--- /dev/null
+++ b/pkgs/by-name/su/sumorobot-manager/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  qt5,
+  fetchFromGitHub,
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
+  buildInputs = [ python3Packages.python ];
+
+  pythonPath = with python3Packages; [
+    pyqt5.dev
+    pyserial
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
index 089b5e867e78..4a33955ecc02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3079,8 +3079,6 @@ with pkgs;
 
   strip-nondeterminism = perlPackages.strip-nondeterminism;
 
-  sumorobot-manager = callPackage ../applications/science/robotics/sumorobot-manager { };
-
   sslscan = callPackage ../tools/security/sslscan {
     openssl = openssl.override { withZlib = true; };
   };
