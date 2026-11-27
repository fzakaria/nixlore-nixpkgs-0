From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sabnzbd: enable unit tests
Date: Fri, 27 Nov 2026 19:39:18 +0000
Message-ID: <594319.patch.a1857e7e4908@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/a1857e7e4908992547ef2fccb76ec046a85b65b6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
---
 pkgs/by-name/sa/sabnzbd/package.nix | 34 +++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 9cdd9565d4b5..cb5408f725fd 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -17,7 +17,7 @@ let
   sabctoolsVersion = "9.6.3";
   sabctoolsHash = "sha256-+qzSDV7JER45yBMmyh5Jor4rJLlcE8KPguPnrBmMkSk=";
 
-  path = lib.makeBinPath [
+  runtimeTools = [
     coreutils
     par2cmdline-turbo
     unrar
@@ -25,6 +25,7 @@ let
     p7zip
     util-linux
   ];
+  path = lib.makeBinPath runtimeTools;
 in
 python3Packages.buildPythonApplication rec {
   version = "5.1.3";
@@ -88,7 +89,36 @@ python3Packages.buildPythonApplication rec {
     zc-lockfile
   ];
 
-  doCheck = false;
+  nativeCheckInputs =
+    runtimeTools
+    ++ (with python3Packages; [
+      flaky
+      lxml
+      pyfakefs
+      pytestCheckHook
+      pytest-asyncio
+      pytest-httpbin
+      pytest-httpserver
+      pytest-mock
+      selenium
+      xmltodict
+    ]);
+
+  disabledTestPaths = [
+    # Functional integration tests use Selenium or Tavern.
+    "tests/test_functional_*.py"
+    # Require internet access.
+    "tests/test_get_addrinfo.py"
+    "tests/test_getipaddress.py"
+    "tests/test_internetspeed.py"
+  ];
+
+  disabledTests = [
+    # Require internet access.
+    "test_added_wiki_entries"
+    "test_http_basic"
+    "test_https_basic"
+  ];
 
   installPhase = ''
     runHook preInstall
