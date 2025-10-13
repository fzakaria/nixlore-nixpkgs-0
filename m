From: "monk3yd" <jegajardog@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.camoufox: init at camoufox 0.4.11
Date: Mon, 13 Oct 2025 03:49:10 +0000
Message-ID: <451547.patch.0aa8ec135d79@nixpkgs.nixlore.dev>
In-Reply-To: <451547@nixpkgs.nixlore.dev>
References: <451547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451547/commits/0aa8ec135d797b963e01f05713752cfe278c7cc6
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An open source anti-detect browser with robust fingerprint injection.
---
 .../python-modules/camoufox/default.nix       | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/camoufox/default.nix

diff --git a/pkgs/development/python-modules/camoufox/default.nix b/pkgs/development/python-modules/camoufox/default.nix
new file mode 100644
index 000000000000..ef6f3c448e15
--- /dev/null
+++ b/pkgs/development/python-modules/camoufox/default.nix
@@ -0,0 +1,68 @@
+# pkgs/development/python-modules/camoufox/default.nix
+
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  # Build-time dependencies
+  poetry-core,
+  # Runtime dependencies
+  browserforge,
+  requests,
+  language-tags,
+  lxml,
+  numpy,
+  platformdirs,
+  playwright,
+  pysocks,
+  pyyaml,
+  screeninfo,
+  tqdm,
+  ua-parser,
+}:
+
+buildPythonPackage rec {
+  pname = "camoufox";
+  version = "0.4.11";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-CiydJKxQcMEE58KxJcCjk39w76QWCE74iv6Uwypy7r4=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    browserforge
+    requests
+    language-tags
+    lxml
+    numpy
+    platformdirs
+    playwright
+    pysocks
+    pyyaml
+    screeninfo
+    tqdm
+    ua-parser
+  ];
+
+  # The import check fails because of network access.
+  # We disable it, which is the standard procedure in this case.
+  doPythonImportsCheck = false;
+
+  # We no longer need this line, as we are disabling the check entirely.
+  # pythonImportsCheck = [ "camoufox" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Lightweight wrapper around the Playwright API to help launch Camoufox.";
+    homepage = "https://camoufox.com/python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fdd045c02a19..f6525888fb95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2331,6 +2331,8 @@ self: super: with self; {
 
   camelot = callPackage ../development/python-modules/camelot { };
 
+  camoufox = callPackage ../development/python-modules/camoufox { };
+
   can-isotp = callPackage ../development/python-modules/can-isotp { };
 
   canals = callPackage ../development/python-modules/canals { };
@@ -7074,7 +7076,7 @@ self: super: with self; {
 
   impacket = callPackage ../development/python-modules/impacket { };
 
-  impit = callPackage ../development/python-modules/impit {};
+  impit = callPackage ../development/python-modules/impit { };
 
   import-expression = callPackage ../development/python-modules/import-expression { };
 
