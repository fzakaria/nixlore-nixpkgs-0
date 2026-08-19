From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.curl-cffi: skip failing tests
Date: Wed, 19 Aug 2026 18:55:13 +0000
Message-ID: <554405.patch.76f3d156ecb1@nixpkgs.nixlore.dev>
In-Reply-To: <554405@nixpkgs.nixlore.dev>
References: <554405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554405/commits/76f3d156ecb1ead4a21d06fd27506a468bcbaafa
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curl-cffi/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 1d328148d6e7..90f0574cd578 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -91,6 +91,13 @@ buildPythonPackage rec {
     "tests/unittest/test_websockets.py::on_message"
     "tests/unittest/test_websockets.py::test_on_data_callback"
     "tests/unittest/test_websockets.py::test_hello_twice_async"
+
+    # Fails on newer versions of http3
+    # remove once 0.16.0 is merged
+    "tests/unittest/test_async_session.py::test_verify"
+    "tests/unittest/test_curl.py::test_verify"
+    "tests/unittest/test_requests.py::test_verify"
+    "tests/unittest/test_requests.py::test_delete_cookies"
   ];
 
   disabledTests = [
