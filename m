From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goofys: fix version, vendorHash; modernize
Date: Sun, 23 Aug 2026 01:17:25 +0000
Message-ID: <555572.patch.5c3c6f819470@nixpkgs.nixlore.dev>
In-Reply-To: <555572@nixpkgs.nixlore.dev>
References: <555572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555572/commits/5c3c6f819470741e477f63282dcd6c14bebedb5b
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goofys/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/goofys/package.nix b/pkgs/by-name/go/goofys/package.nix
index 3bf49d7232a4..734a191d4561 100644
--- a/pkgs/by-name/go/goofys/package.nix
+++ b/pkgs/by-name/go/goofys/package.nix
@@ -3,27 +3,32 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule {
   pname = "goofys";
-  version = "unstable-2022-04-21";
+  version = "0.24.0-unstable-2022-04-21";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kahing";
     repo = "goofys";
     # Same as v0.24.0 but migrated to Go modules
     rev = "829d8e5ce20faa3f9f6f054077a14325e00e9249";
-    sha256 = "sha256-6yVMNSwwPZlADXuPBDRlgoz4Stuz2pgv6r6+y2/C8XY=";
+    hash = "sha256-6yVMNSwwPZlADXuPBDRlgoz4Stuz2pgv6r6+y2/C8XY=";
   };
 
-  vendorHash = "sha256-shFld293pdmVcnu3p0NoBmPGLJddZd4O/gJ8klgdlQ8=";
+  vendorHash = "sha256-2N8MshBo9+2q8K00eTW5So6d8ZNRzOfQkEKmxR428gI=";
 
-  subPackages = [ "." ];
+  # Tests require networking
+  doCheck = false;
 
-  # Tests are using networking
-  postPatch = ''
-    rm internal/*_test.go
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  preVersionCheck = ''
+    export version=0.24.0
   '';
 
   meta = {
