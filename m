From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datafusion: add zstd to buildInputs
Date: Sun, 01 Nov 2026 23:22:43 +0000
Message-ID: <581995.patch.1f06be60530b@nixpkgs.nixlore.dev>
In-Reply-To: <581995@nixpkgs.nixlore.dev>
References: <581995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581995/commits/1f06be60530bad64f2b6866bec1924815fb28341
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datafusion/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index 70b0d09267eb..463a91b51168 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -7,10 +7,11 @@
   pythonOlder,
 
   # nativeBuildInputs
+  pkg-config,
   protoc,
 
   # buildInputs
-  protobuf,
+  pkgsHostTarget,
 
   # dependencies
   cloudpickle,
@@ -49,11 +50,13 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
+    pkg-config
     protoc
   ];
 
   buildInputs = [
-    protobuf
+    pkgsHostTarget.protobuf
+    pkgsHostTarget.zstd
   ];
 
   dependencies = [
