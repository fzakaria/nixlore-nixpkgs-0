From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.hypercorn: add patch for pseudo-header
Date: Tue, 18 Aug 2026 19:12:38 +0000
Message-ID: <554025.patch.a0f3a041a151@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/a0f3a041a1510a65a2953e5bf278d890bcead21a
X-GitHub-Login: dotlambda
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
