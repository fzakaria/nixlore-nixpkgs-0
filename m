From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acd_cli: migrate to by-name
Date: Sun, 27 Jul 2025 15:06:42 +0000
Message-ID: <428863.patch.b440e5978659@nixpkgs.nixlore.dev>
In-Reply-To: <428863@nixpkgs.nixlore.dev>
References: <428863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428863/commits/b440e5978659b91d54d546be0835fdb76d82eccd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

acd_cli: refactor package definitions

acd_cli: fix accidental rename of acd-cli
---
 .../networking/sync/acd_cli/default.nix       | 59 -------------------
 pkgs/by-name/ac/acd-cli/package.nix           | 51 ++++++++++++++++
 pkgs/top-level/all-packages.nix               | 14 -----
 3 files changed, 51 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/acd_cli/default.nix
 create mode 100644 pkgs/by-name/ac/acd-cli/package.nix

diff --git a/pkgs/applications/networking/sync/acd_cli/default.nix b/pkgs/applications/networking/sync/acd_cli/default.nix
deleted file mode 100644
index 4124fe379d1c..000000000000
--- a/pkgs/applications/networking/sync/acd_cli/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonApplication,
-  fuse,
-  appdirs,
-  colorama,
-  python-dateutil,
-  requests,
-  requests-toolbelt,
-  fusepy,
-  sqlalchemy,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "acd_cli";
-  version = "0.3.2";
-  format = "setuptools";
-
-  doCheck = false;
-
-  src = fetchFromGitHub {
-    owner = "yadayada";
-    repo = pname;
-    rev = version;
-    sha256 = "0a0fr632l24a3jmgla3b1vcm50ayfa9hdbp677ch1chwj5dq4zfp";
-  };
-
-  propagatedBuildInputs = [
-    appdirs
-    colorama
-    python-dateutil
-    fusepy
-    requests
-    requests-toolbelt
-    setuptools
-    sqlalchemy
-  ];
-
-  makeWrapperArgs = [ "--prefix LIBFUSE_PATH : ${lib.getLib fuse}/lib/libfuse.so" ];
-
-  postFixup = ''
-    function lnOverBin() {
-      rm -f $out/bin/{$2,.$2-wrapped}
-      ln -s $out/bin/$1 $out/bin/$2
-    }
-    lnOverBin acd_cli.py acd-cli
-    lnOverBin acd_cli.py acd_cli
-    lnOverBin acd_cli.py acdcli
-  '';
-
-  meta = with lib; {
-    description = "Command line interface and FUSE filesystem for Amazon Cloud Drive";
-    homepage = "https://github.com/yadayada/acd_cli";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ edwtjo ];
-  };
-}
diff --git a/pkgs/by-name/ac/acd-cli/package.nix b/pkgs/by-name/ac/acd-cli/package.nix
new file mode 100644
index 000000000000..54f2e51368ad
--- /dev/null
+++ b/pkgs/by-name/ac/acd-cli/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  fuse,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "acd-cli";
+  version = "0.3.2";
+  format = "setuptools";
+
+  doCheck = false;
+
+  src = fetchFromGitHub {
+    owner = "yadayada";
+    repo = "acd_cli";
+    tag = version;
+    hash = "sha256-132CW5EcsgDZOeauBpNyXoFS2Q5rKPqqHIoIKobJDig=";
+  };
+
+  dependencies = with python3Packages; [
+    appdirs
+    colorama
+    python-dateutil
+    fusepy
+    requests
+    requests-toolbelt
+    setuptools
+    sqlalchemy
+  ];
+
+  makeWrapperArgs = [ "--prefix LIBFUSE_PATH : ${lib.getLib fuse}/lib/libfuse.so" ];
+
+  postFixup = ''
+    function lnOverBin() {
+      rm -f $out/bin/{$2,.$2-wrapped}
+      ln -s $out/bin/$1 $out/bin/$2
+    }
+    lnOverBin acd_cli.py acd-cli
+    lnOverBin acd_cli.py acd_cli
+    lnOverBin acd_cli.py acdcli
+  '';
+
+  meta = {
+    description = "Command line interface and FUSE filesystem for Amazon Cloud Drive";
+    homepage = "https://github.com/yadayada/acd_cli";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ edwtjo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c0ce59e7cf5..17ffb898ddcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11640,20 +11640,6 @@ with pkgs;
     patches = config."2bwm".patches or [ ];
   };
 
-  acd-cli = callPackage ../applications/networking/sync/acd_cli {
-    inherit (python3Packages)
-      buildPythonApplication
-      appdirs
-      colorama
-      python-dateutil
-      requests
-      requests-toolbelt
-      setuptools
-      sqlalchemy
-      fusepy
-      ;
-  };
-
   inherit (qt6Packages.callPackage ../applications/office/activitywatch { })
     aw-qt
     aw-notify
