From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mir-qualia: migrate to by-name
Date: Tue, 09 Jun 2026 01:25:03 +0000
Message-ID: <529731.patch.50f2a13e49a2@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731/commits/50f2a13e49a21c2a6d017c7813970b27debcd863
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mir-qualia/package.nix | 27 ++++++++++++++++++++++++++
 pkgs/tools/text/mir-qualia/default.nix | 27 --------------------------
 pkgs/top-level/all-packages.nix        |  4 ----
 3 files changed, 27 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/mi/mir-qualia/package.nix
 delete mode 100644 pkgs/tools/text/mir-qualia/default.nix

diff --git a/pkgs/by-name/mi/mir-qualia/package.nix b/pkgs/by-name/mi/mir-qualia/package.nix
new file mode 100644
index 000000000000..cf1ca8593f11
--- /dev/null
+++ b/pkgs/by-name/mi/mir-qualia/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  python3Packages,
+  fetchurl,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mir.qualia";
+  version = "2.0.0";
+  format = "setuptools";
+  doCheck = false; # 2.0.0-released pytests are broken
+
+  buildInputs = with python3Packages; [ pytest ];
+
+  src = fetchurl {
+    url = "mirror://pypi/m/mir.qualia/mir.qualia-${finalAttrs.version}.tar.gz";
+    sha256 = "1ybq6jb5clh9hw0sp3idp4hjv2gkm9yiaph48gcc208affflc8m9";
+  };
+
+  meta = {
+    description = "Dynamically enable sections of config files";
+    mainProgram = "qualia";
+    homepage = "https://github.com/darkfeline/mir.qualia";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.srhb ];
+  };
+})
diff --git a/pkgs/tools/text/mir-qualia/default.nix b/pkgs/tools/text/mir-qualia/default.nix
deleted file mode 100644
index 95da7c83e755..000000000000
--- a/pkgs/tools/text/mir-qualia/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchurl,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mir.qualia";
-  version = "2.0.0";
-  format = "setuptools";
-  doCheck = false; # 2.0.0-released pytests are broken
-
-  buildInputs = with pythonPackages; [ pytest ];
-
-  src = fetchurl {
-    url = "mirror://pypi/m/mir.qualia/mir.qualia-${version}.tar.gz";
-    sha256 = "1ybq6jb5clh9hw0sp3idp4hjv2gkm9yiaph48gcc208affflc8m9";
-  };
-
-  meta = {
-    description = "Dynamically enable sections of config files";
-    mainProgram = "qualia";
-    homepage = "https://github.com/darkfeline/mir.qualia";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.srhb ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbf5b4e2a9da..a1698fcfed5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2629,10 +2629,6 @@ with pkgs;
 
   miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
 
-  mir-qualia = callPackage ../tools/text/mir-qualia {
-    pythonPackages = python3Packages;
-  };
-
   mitmproxy = with python3Packages; toPythonApplication mitmproxy;
 
   mjpegtoolsFull = mjpegtools.override {
