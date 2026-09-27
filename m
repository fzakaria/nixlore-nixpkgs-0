From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zulip-emoji-mapping: fix build backend
Date: Sun, 27 Sep 2026 02:39:04 +0000
Message-ID: <567317.patch.8b0d047877b2@nixpkgs.nixlore.dev>
In-Reply-To: <567317@nixpkgs.nixlore.dev>
References: <567317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567317/commits/8b0d047877b271d191c26f6f8f4b04fd6f1ed31f
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zulip-emoji-mapping/default.nix  | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
index d27d2fd355b0..bcaba9037120 100644
--- a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
+++ b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  poetry-core,
 }:
 
 buildPythonPackage rec {
@@ -17,8 +17,17 @@ buildPythonPackage rec {
     hash = "sha256-logm5uAnLAcFqI7mUxKEO9ZmHqRkd6CFiCW4B5tqZzg=";
   };
 
+  postPatch = ''
+    cat >> pyproject.toml <<EOF
+
+    [build-system]
+    requires = ["poetry-core"]
+    build-backend = "poetry.core.masonry.api"
+    EOF
+  '';
+
   build-system = [
-    setuptools
+    poetry-core
   ];
 
   pythonImportsCheck = [
