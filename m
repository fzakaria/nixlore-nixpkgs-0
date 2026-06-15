From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/38] s3cmd: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:09 +0000
Message-ID: <532002.patch.49071a1731a0@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/49071a1731a084f351e327267796da3d73874a24
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bba00bf25d4ae36487a01f40c9e9c0e6ca3b479)
---
 pkgs/by-name/s3/s3cmd/package.nix       | 31 +++++++++++++++++++++++++
 pkgs/tools/networking/s3cmd/default.nix | 31 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/s3/s3cmd/package.nix
 delete mode 100644 pkgs/tools/networking/s3cmd/default.nix

diff --git a/pkgs/by-name/s3/s3cmd/package.nix b/pkgs/by-name/s3/s3cmd/package.nix
new file mode 100644
index 000000000000..7e76de2f114d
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
+  propagatedBuildInputs = with python3Packages; [
+    python-magic
+    python-dateutil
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
index 7e76de2f114d..000000000000
--- a/pkgs/tools/networking/s3cmd/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  propagatedBuildInputs = with python3Packages; [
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
index 4e70fbe4edc1..be443fd8aed9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3068,8 +3068,6 @@ with pkgs;
 
   ruby-lsp = rubyPackages.ruby-lsp;
 
-  s3cmd = callPackage ../tools/networking/s3cmd { };
-
   s3-credentials = with python3Packages; toPythonApplication s3-credentials;
 
   safety-cli = with python3.pkgs; toPythonApplication safety;
