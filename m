From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] python3Packages.sdkmanager: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:58 +0000
Message-ID: <482889.patch.b69de2fc620c@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/b69de2fc620cba0eb5c334e65ee0ed8890dd9dc0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdkmanager/package.nix        |  5 ++
 pkgs/by-name/sd/sdkmanager/unwrapped.nix      | 53 +++++++++++++++++++
 .../python-modules/sdkmanager/default.nix     | 53 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 59 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/sd/sdkmanager/package.nix
 create mode 100644 pkgs/by-name/sd/sdkmanager/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/sdkmanager/default.nix

diff --git a/pkgs/by-name/sd/sdkmanager/package.nix b/pkgs/by-name/sd/sdkmanager/package.nix
new file mode 100644
index 000000000000..82d3a69f19d0
--- /dev/null
+++ b/pkgs/by-name/sd/sdkmanager/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.sdkmanager
diff --git a/pkgs/by-name/sd/sdkmanager/unwrapped.nix b/pkgs/by-name/sd/sdkmanager/unwrapped.nix
new file mode 100644
index 000000000000..7b37dcaec005
--- /dev/null
+++ b/pkgs/by-name/sd/sdkmanager/unwrapped.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  pythonAtLeast,
+  argcomplete,
+  requests,
+  setuptools,
+  looseversion,
+  gnupg,
+}:
+
+buildPythonPackage rec {
+  pname = "sdkmanager";
+  version = "0.6.11";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "fdroid";
+    repo = "sdkmanager";
+    tag = version;
+    hash = "sha256-UBBko5copc5y9kdUr8jqJgijxRLfpRuJmT1QSow/eVg=";
+  };
+
+  pythonRelaxDeps = [ "urllib3" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    argcomplete
+    requests
+  ]
+  ++ requests.optional-dependencies.socks
+  ++ lib.optionals (pythonAtLeast "3.12") [ looseversion ];
+
+  postInstall = ''
+    wrapProgram $out/bin/sdkmanager \
+      --suffix PATH : ${lib.makeBinPath [ gnupg ]}
+  '';
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "sdkmanager" ];
+
+  meta = {
+    homepage = "https://gitlab.com/fdroid/sdkmanager";
+    description = "Drop-in replacement for sdkmanager from the Android SDK written in Python";
+    mainProgram = "sdkmanager";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ linsui ];
+  };
+}
diff --git a/pkgs/development/python-modules/sdkmanager/default.nix b/pkgs/development/python-modules/sdkmanager/default.nix
deleted file mode 100644
index 7b37dcaec005..000000000000
--- a/pkgs/development/python-modules/sdkmanager/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitLab,
-  pythonAtLeast,
-  argcomplete,
-  requests,
-  setuptools,
-  looseversion,
-  gnupg,
-}:
-
-buildPythonPackage rec {
-  pname = "sdkmanager";
-  version = "0.6.11";
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    owner = "fdroid";
-    repo = "sdkmanager";
-    tag = version;
-    hash = "sha256-UBBko5copc5y9kdUr8jqJgijxRLfpRuJmT1QSow/eVg=";
-  };
-
-  pythonRelaxDeps = [ "urllib3" ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    argcomplete
-    requests
-  ]
-  ++ requests.optional-dependencies.socks
-  ++ lib.optionals (pythonAtLeast "3.12") [ looseversion ];
-
-  postInstall = ''
-    wrapProgram $out/bin/sdkmanager \
-      --suffix PATH : ${lib.makeBinPath [ gnupg ]}
-  '';
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "sdkmanager" ];
-
-  meta = {
-    homepage = "https://gitlab.com/fdroid/sdkmanager";
-    description = "Drop-in replacement for sdkmanager from the Android SDK written in Python";
-    mainProgram = "sdkmanager";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ linsui ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 317d3bfe62e6..4ee85c9da527 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1017,8 +1017,6 @@ with pkgs;
 
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
-  sdkmanager = with python3Packages; toPythonApplication sdkmanager;
-
   shaperglot = with python3Packages; toPythonApplication shaperglot;
 
   ufolint = with python3Packages; toPythonApplication ufolint;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 422c66077c64..0cdc0c2c4f8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17330,7 +17330,7 @@ self: super: with self; {
 
   sdjson = callPackage ../development/python-modules/sdjson { };
 
-  sdkmanager = callPackage ../development/python-modules/sdkmanager { };
+  sdkmanager = callPackage ../by-name/sd/sdkmanager/unwrapped.nix { };
 
   sdnotify = callPackage ../development/python-modules/sdnotify { };
 
