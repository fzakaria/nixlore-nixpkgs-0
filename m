From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/43] s3cmd: migrate to by-name
Date: Mon, 11 May 2026 22:15:46 +0000
Message-ID: <519173.patch.e689d06f0a5b@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/e689d06f0a5bfea36a7bd60a9ac9ddd019113d11
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s3/s3cmd/package.nix       | 31 +++++++++++++++++++++++
 pkgs/tools/networking/s3cmd/default.nix | 33 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 31 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/s3/s3cmd/package.nix
 delete mode 100644 pkgs/tools/networking/s3cmd/default.nix

diff --git a/pkgs/by-name/s3/s3cmd/package.nix b/pkgs/by-name/s3/s3cmd/package.nix
new file mode 100644
index 000000000000..f88f29eb4772
--- /dev/null
+++ b/pkgs/by-name/s3/s3cmd/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "s3cmd";
+  version = "2.4.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "s3tools";
+    repo = "s3cmd";
+    tag = "v${version}";
+    sha256 = "sha256-cxwf6+9WFt3U7+JdKRgZxFElD+Dgf2P2VyejHVoiDJk=";
+  };
+
+  propagatedBuildInputs = [
+    python3Packages.python-magic
+    python3Packages.python-dateutil
+  ];
+
+  meta = {
+    homepage = "https://s3tools.org/s3cmd";
+    description = "Command line tool for managing Amazon S3 and CloudFront services";
+    mainProgram = "s3cmd";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/networking/s3cmd/default.nix b/pkgs/tools/networking/s3cmd/default.nix
deleted file mode 100644
index 72d23e85acbe..000000000000
--- a/pkgs/tools/networking/s3cmd/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  python-magic,
-  python-dateutil,
-}:
-
-buildPythonApplication rec {
-  pname = "s3cmd";
-  version = "2.4.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "s3tools";
-    repo = "s3cmd";
-    tag = "v${version}";
-    sha256 = "sha256-cxwf6+9WFt3U7+JdKRgZxFElD+Dgf2P2VyejHVoiDJk=";
-  };
-
-  propagatedBuildInputs = [
-    python-magic
-    python-dateutil
-  ];
-
-  meta = {
-    homepage = "https://s3tools.org/s3cmd";
-    description = "Command line tool for managing Amazon S3 and CloudFront services";
-    mainProgram = "s3cmd";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9c504eae7d2..ae1f6c5dce38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3192,8 +3192,6 @@ with pkgs;
 
   ruby-lsp = rubyPackages.ruby-lsp;
 
-  s3cmd = python3Packages.callPackage ../tools/networking/s3cmd { };
-
   s3-credentials = with python3Packages; toPythonApplication s3-credentials;
 
   safety-cli = with python3.pkgs; toPythonApplication safety;
