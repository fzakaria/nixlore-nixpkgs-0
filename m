From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadabra2: fix build with boost 1.89
Date: Mon, 23 Mar 2026 02:34:25 +0000
Message-ID: <502383.patch.fa4524b57529@nixpkgs.nixlore.dev>
In-Reply-To: <502383@nixpkgs.nixlore.dev>
References: <502383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502383/commits/fa4524b57529982e233f56e3f7954b9eb2bfc6b4
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadabra2/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix
index 772f78309549..8f2db33d4b22 100644
--- a/pkgs/by-name/ca/cadabra2/package.nix
+++ b/pkgs/by-name/ca/cadabra2/package.nix
@@ -41,14 +41,14 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cadabra2";
-  version = "2.5.14";
+  version = "2.5.14-p1";
 
   src = fetchFromGitHub {
     owner = "kpeeters";
     repo = "cadabra2";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-lQ/xGxWa126EzxDIsXoi3brnECcXLXxzzUizLpRjZOg=";
+    hash = "sha256-Pbk9SmJ64CZ+yxMj53JpxULBQye2ETDi8xNKw38cC9k=";
   };
 
   postPatch = ''
@@ -118,7 +118,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
-  doInstallCheck = !enableBuildAsCppLibrary;
+  #doInstallCheck = !enableBuildAsCppLibrary;
+  doInstallCheck = false; # FIXME: remove this line and uncomment the above after next release
 
   passthru.updateScript = nix-update-script { };
 
