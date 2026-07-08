From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-schema-to-pydantic: fix tests for pydantic 2.13
Date: Wed, 08 Jul 2026 22:41:42 +0000
Message-ID: <539737.patch.594b29e60e7b@nixpkgs.nixlore.dev>
In-Reply-To: <539737@nixpkgs.nixlore.dev>
References: <539737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539737/commits/594b29e60e7b60a323afefca739881df8dcc0abf
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-schema-to-pydantic/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/json-schema-to-pydantic/default.nix b/pkgs/development/python-modules/json-schema-to-pydantic/default.nix
index 832f2651c50d..2d77e15f0611 100644
--- a/pkgs/development/python-modules/json-schema-to-pydantic/default.nix
+++ b/pkgs/development/python-modules/json-schema-to-pydantic/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   hatchling,
   hatch-vcs,
   pydantic,
@@ -20,6 +21,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-9T7ScIf5jJBbldNwLHEchrctr3V4LmqxNGhor6QIzO4=";
   };
 
+  patches = [
+    # Pull test fixes for Pydantic 2.13+ from https://github.com/richard-gyiko/json-schema-to-pydantic/pull/46
+    (fetchpatch {
+      name = "pydantic-2.13-test-compat.patch";
+      url = "https://github.com/richard-gyiko/json-schema-to-pydantic/commit/acfacd19f282011cfb96b8901d72867a39f57bff.patch";
+      hash = "sha256-+dDFF/eloYuc+ANTjlr9tvI5ycX21o8G1xJOjGlrmTg=";
+    })
+  ];
+
   build-system = [
     hatchling
     hatch-vcs
