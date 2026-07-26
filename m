From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.github3-py: fix build
Date: Sun, 26 Jul 2026 14:22:58 +0000
Message-ID: <545970.patch.2199399c76e9@nixpkgs.nixlore.dev>
In-Reply-To: <545970@nixpkgs.nixlore.dev>
References: <545970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545970/commits/2199399c76e938531b81afdc31d12eecf5de9620
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by requests bump to 2.34

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../0001-fix-tests-with-requests-2.34.patch   | 43 +++++++++++++++++++
 .../python-modules/github3-py/default.nix     |  5 +++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/github3-py/0001-fix-tests-with-requests-2.34.patch

diff --git a/pkgs/development/python-modules/github3-py/0001-fix-tests-with-requests-2.34.patch b/pkgs/development/python-modules/github3-py/0001-fix-tests-with-requests-2.34.patch
new file mode 100644
index 000000000000..e8f7f325362e
--- /dev/null
+++ b/pkgs/development/python-modules/github3-py/0001-fix-tests-with-requests-2.34.patch
@@ -0,0 +1,43 @@
+From d3882be89d276646281de9aadc2b6fbcfbca0f08 Mon Sep 17 00:00:00 2001
+From: phanirithvij <phanirithvij2000@gmail.com>
+Date: Sun, 26 Jul 2026 19:30:35 +0530
+Subject: [PATCH] fix tests with requests 2.34
+
+Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
+---
+ tests/unit/test_github_session.py | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/tests/unit/test_github_session.py b/tests/unit/test_github_session.py
+index d57e9b41..d7b4a051 100644
+--- a/tests/unit/test_github_session.py
++++ b/tests/unit/test_github_session.py
+@@ -40,7 +40,7 @@ class TestGitHubSession:
+         r = s.get("http://example.com")
+         assert r is response
+         request_mock.assert_called_once_with(
+-            "GET", "http://example.com", allow_redirects=True, timeout=(4, 10)
++            "GET", "http://example.com", params=None, allow_redirects=True, timeout=(4, 10)
+         )
+ 
+     @unittest.mock.patch.object(requests.Session, "request")
+@@ -57,6 +57,7 @@ class TestGitHubSession:
+         request_mock.assert_called_once_with(
+             "GET",
+             "http://example.com",
++            params=None,
+             allow_redirects=True,
+             timeout=(300, 400),
+         )
+@@ -148,7 +149,7 @@ class TestGitHubSession:
+         r = s.get("http://example.com")
+         assert r is response
+         request_mock.assert_called_once_with(
+-            "GET", "http://example.com", allow_redirects=True, timeout=(4, 10)
++            "GET", "http://example.com", params=None, allow_redirects=True, timeout=(4, 10)
+         )
+ 
+     @unittest.mock.patch.object(requests.Session, "request")
+-- 
+2.54.0
+
diff --git a/pkgs/development/python-modules/github3-py/default.nix b/pkgs/development/python-modules/github3-py/default.nix
index ac00f0965b70..109f46cba9ae 100644
--- a/pkgs/development/python-modules/github3-py/default.nix
+++ b/pkgs/development/python-modules/github3-py/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-iaI9FqsPGM5R7JGoG+qRdQygMzbYUDX28j1S/IeLfrA=";
   };
 
+  patches = [
+    # https://github.com/sigmavirus24/github3.py/pull/1359
+    ./0001-fix-tests-with-requests-2.34.patch
+  ];
+
   build-system = [ hatchling ];
 
   dependencies = [
