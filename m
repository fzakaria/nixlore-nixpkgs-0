From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.datafusion: add zstd to buildInputs
Date: Thu, 29 Oct 2026 06:09:05 +0000
Message-ID: <580394.patch.1f06be60530b@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/1f06be60530bad64f2b6866bec1924815fb28341
X-GitHub-Login: vcunat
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
