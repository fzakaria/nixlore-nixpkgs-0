From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.curl-cffi: disable more tests that hang
Date: Mon, 17 Nov 2025 02:38:30 +0000
Message-ID: <462450.patch.c9c25113558e@nixpkgs.nixlore.dev>
In-Reply-To: <462450@nixpkgs.nixlore.dev>
References: <462450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462450/commits/c9c25113558ec81cb0e066ba505cf2e50a3ce7e2
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, these reproducably hung on an x86_64 machine with two 40-thread NUMA nodes (80 total).
---
 pkgs/development/python-modules/curl-cffi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 310fd84f70ad..5875f4a29b9b 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -104,6 +104,10 @@ buildPythonPackage rec {
     "tests/unittest/test_websockets.py::test_websocket"
     # Runs out of memory while testing
     "tests/unittest/test_websockets.py::test_receive_large_messages_run_forever"
+    # Fails on high core-count machines (including x86_64)
+    "tests/unittest/test_websockets.py::on_message"
+    "tests/unittest/test_websockets.py::test_on_data_callback"
+    "tests/unittest/test_websockets.py::test_hello_twice_async"
   ];
 
   disabledTests = [
