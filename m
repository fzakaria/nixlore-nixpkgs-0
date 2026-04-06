From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spoof-mac: migrate to by-name
Date: Mon, 06 Apr 2026 23:34:01 +0000
Message-ID: <507417.patch.cb6caa4c64d7@nixpkgs.nixlore.dev>
In-Reply-To: <507417@nixpkgs.nixlore.dev>
References: <507417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507417/commits/cb6caa4c64d7db1a3cbd4d30eb23e88b3606dc93
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoof-mac/package.nix       | 33 ++++++++++++++++++++
 pkgs/tools/networking/spoof-mac/default.nix | 34 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 33 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/sp/spoof-mac/package.nix
 delete mode 100644 pkgs/tools/networking/spoof-mac/default.nix

diff --git a/pkgs/by-name/sp/spoof-mac/package.nix b/pkgs/by-name/sp/spoof-mac/package.nix
new file mode 100644
index 000000000000..4476393baa53
--- /dev/null
+++ b/pkgs/by-name/sp/spoof-mac/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonPackage {
+  pname = "spoof-mac";
+  version = "unstable-2018-01-27";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "feross";
+    repo = "SpoofMAC";
+    rev = "2cfc796150ef48009e9b765fe733e37d82c901e0";
+    sha256 = "sha256-Qiu0URjUyx8QDVQQUFGxPax0J80e2m4+bPJeqFoKxX8=";
+  };
+
+  propagatedBuildInputs = [ python3Packages.docopt ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "spoofmac" ];
+
+  meta = {
+    description = "Change your MAC address for debugging purposes";
+    homepage = "https://github.com/feross/SpoofMAC";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siraben ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/networking/spoof-mac/default.nix b/pkgs/tools/networking/spoof-mac/default.nix
deleted file mode 100644
index d631fa0aac2f..000000000000
--- a/pkgs/tools/networking/spoof-mac/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  docopt,
-}:
-
-buildPythonPackage {
-  pname = "spoof-mac";
-  version = "unstable-2018-01-27";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "feross";
-    repo = "SpoofMAC";
-    rev = "2cfc796150ef48009e9b765fe733e37d82c901e0";
-    sha256 = "sha256-Qiu0URjUyx8QDVQQUFGxPax0J80e2m4+bPJeqFoKxX8=";
-  };
-
-  propagatedBuildInputs = [ docopt ];
-
-  # No tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "spoofmac" ];
-
-  meta = {
-    description = "Change your MAC address for debugging purposes";
-    homepage = "https://github.com/feross/SpoofMAC";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ siraben ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c6306892b86..7573901df399 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3436,8 +3436,6 @@ with pkgs;
   spire-agent = spire.agent;
   spire-server = spire.server;
 
-  spoof-mac = python3Packages.callPackage ../tools/networking/spoof-mac { };
-
   stirling-pdf-desktop = callPackage ../by-name/st/stirling-pdf/package.nix {
     isDesktopVariant = true;
   };
