From: "Mag1cByt3s" <ppeinecke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apachetomcatscanner: patch urllib3 2.x compatibility, fix mainProgram
Date: Mon, 26 Jan 2026 03:12:52 +0000
Message-ID: <483857.patch.e5e48e4e2671@nixpkgs.nixlore.dev>
In-Reply-To: <483857@nixpkgs.nixlore.dev>
References: <483857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483857/commits/e5e48e4e26717237be1285bc93dd242d2b919b28
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace postPatch sed with a patch file that drops the
  urllib3.util.ssl_.DEFAULT_CIPHERS line (removed in urllib3 2.x)
- fix mainProgram to match actual binary name (apachetomcatscanner)
---
 .../ap/apachetomcatscanner/package.nix        | 11 ++++-----
 ...llib3-default-ciphers-attributeerror.patch | 24 +++++++++++++++++++
 2 files changed, 29 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ap/apachetomcatscanner/urllib3-default-ciphers-attributeerror.patch

diff --git a/pkgs/by-name/ap/apachetomcatscanner/package.nix b/pkgs/by-name/ap/apachetomcatscanner/package.nix
index 68987cf028f1..829dc007baa7 100644
--- a/pkgs/by-name/ap/apachetomcatscanner/package.nix
+++ b/pkgs/by-name/ap/apachetomcatscanner/package.nix
@@ -16,11 +16,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-9gaue/XfxtU+5URYfg+uYaNcx8G3Eu9DgVEpj/lk8TY=";
   };
 
-  # Posted a PR for discussion upstream that can be followed:
-  # https://github.com/p0dalirius/ApacheTomcatScanner/pull/32
-  postPatch = ''
-    sed -i '/apachetomcatscanner=apachetomcatscanner\.__main__:main/d' setup.py
-  '';
+  patches = [
+    # fix compatibility with urllib3 2.x
+    ./urllib3-default-ciphers-attributeerror.patch
+  ];
 
   pythonRelaxDeps = [
     "requests"
@@ -47,6 +46,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/p0dalirius/ApacheTomcatScanner/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "ApacheTomcatScanner";
+    mainProgram = "apachetomcatscanner";
   };
 })
diff --git a/pkgs/by-name/ap/apachetomcatscanner/urllib3-default-ciphers-attributeerror.patch b/pkgs/by-name/ap/apachetomcatscanner/urllib3-default-ciphers-attributeerror.patch
new file mode 100644
index 000000000000..df62bb28093b
--- /dev/null
+++ b/pkgs/by-name/ap/apachetomcatscanner/urllib3-default-ciphers-attributeerror.patch
@@ -0,0 +1,24 @@
+diff --git a/apachetomcatscanner/utils/network.py b/apachetomcatscanner/utils/network.py
+index 0d8bd45..14fe83b 100644
+--- a/apachetomcatscanner/utils/network.py
++++ b/apachetomcatscanner/utils/network.py
+@@ -12,7 +12,6 @@ import requests
+ # Disable warnings of insecure connection for invalid certificates
+ requests.packages.urllib3.disable_warnings()
+ # Allow use of deprecated and weak cipher methods
+-requests.packages.urllib3.util.ssl_.DEFAULT_CIPHERS += ":HIGH:!DH:!aNULL"
+ try:
+     requests.packages.urllib3.contrib.pyopenssl.util.ssl_.DEFAULT_CIPHERS += (
+         ":HIGH:!DH:!aNULL"
+diff --git a/apachetomcatscanner/utils/scan.py b/apachetomcatscanner/utils/scan.py
+index bbd1c17..5a0f541 100644
+--- a/apachetomcatscanner/utils/scan.py
++++ b/apachetomcatscanner/utils/scan.py
+@@ -20,7 +20,6 @@ from apachetomcatscanner.utils.network import is_http_accessible, is_port_open
+ # Disable warnings of insecure connection for invalid certificates
+ requests.packages.urllib3.disable_warnings()
+ # Allow use of deprecated and weak cipher methods
+-requests.packages.urllib3.util.ssl_.DEFAULT_CIPHERS += ":HIGH:!DH:!aNULL"
+ try:
+     requests.packages.urllib3.contrib.pyopenssl.util.ssl_.DEFAULT_CIPHERS += (
+         ":HIGH:!DH:!aNULL"
