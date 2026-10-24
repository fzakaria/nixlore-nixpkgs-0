From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.protobuf-py: 0.2.0 -> 0.7.0
Date: Sat, 24 Oct 2026 12:49:40 +0000
Message-ID: <578312.patch.d81771941248@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312/commits/d81771941248feecc5bff5b9047f1921976b1d66
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bufbuild/protobuf-py/releases/tag/0.7.0
---
 .../python-modules/protobuf-py/default.nix          | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf-py/default.nix b/pkgs/development/python-modules/protobuf-py/default.nix
index bd3fa273b637..b93cbc67039b 100644
--- a/pkgs/development/python-modules/protobuf-py/default.nix
+++ b/pkgs/development/python-modules/protobuf-py/default.nix
@@ -8,13 +8,14 @@
 
   # dependencies
   protobuf-py-ext,
+  protobuf-py-pure,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "protobuf-py";
   # connectrpc requires this exact version and e2b requires <0.2; bump all three
   # together.
-  version = "0.2.0";
+  version = "0.7.0";
   pyproject = true;
 
   # No tag on GitHub for this release: bufbuild/protobuf-py's only tag is v0.2.0,
@@ -25,9 +26,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-LOxHwEYvjQv8Ghy76c92bsZcqVEwcA8K/rli6dfTRU8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.13,<0.14" "uv_build"
+  '';
+
   build-system = [ uv-build ];
 
-  dependencies = [ protobuf-py-ext ];
+  dependencies = [
+    protobuf-py-ext
+    protobuf-py-pure
+  ];
 
   pythonImportsCheck = [ "protobuf" ];
 
