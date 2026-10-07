From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.hypercorn: add patch for pseudo-header
Date: Wed, 07 Oct 2026 18:13:23 +0000
Message-ID: <571450.patch.3981be178490@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/3981be178490054ea339a57c1711e0e3b787ecff
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hypercorn/default.nix      | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
index 90b53d2de96d..7fb79ecf800c 100644
--- a/pkgs/development/python-modules/hypercorn/default.nix
+++ b/pkgs/development/python-modules/hypercorn/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   aioquic,
   h11,
   h2,
@@ -28,6 +29,15 @@ buildPythonPackage rec {
     hash = "sha256-RNurpDq5Z3N9Wv9Hq/l6A3yKUriCCKx9BrbrWGwBsUk=";
   };
 
+  patches = [
+    # add :protocol pseudo-header for Extended CONNECT, https://github.com/pgjones/hypercorn/pull/371
+    (fetchpatch2 {
+      name = "add-header.patch";
+      url = "https://github.com/pgjones/hypercorn/commit/9c1f350e2637cfa0287aad2ae9a5bfd003a1d248.patch";
+      hash = "sha256-vHCed1mU/ajHkBVH7IZ8kfuEZQyQi++UL4xhBr6LePk=";
+    })
+  ];
+
   postPatch = ''
     sed -i "/^addopts/d" pyproject.toml
   '';
@@ -59,12 +69,16 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hypercorn" ];
 
+  disabledTests = [
+    "test_http2_websocket"
+  ];
+
   meta = {
-    changelog = "https://github.com/pgjones/hypercorn/blob/${src.tag}/CHANGELOG.rst";
-    homepage = "https://github.com/pgjones/hypercorn";
     description = "ASGI web server inspired by Gunicorn";
-    mainProgram = "hypercorn";
+    homepage = "https://github.com/pgjones/hypercorn";
+    changelog = "https://github.com/pgjones/hypercorn/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dgliwka ];
+    mainProgram = "hypercorn";
   };
 }
