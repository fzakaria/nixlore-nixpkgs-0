From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capstone: modernize
Date: Mon, 21 Sep 2026 03:41:55 +0000
Message-ID: <565405.patch.6a23e97887b4@nixpkgs.nixlore.dev>
In-Reply-To: <565405@nixpkgs.nixlore.dev>
References: <565405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565405/commits/6a23e97887b4fbb44e2295761e0caadd839bfe08
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ca/capstone/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/capstone/package.nix b/pkgs/by-name/ca/capstone/package.nix
index b464b9d53885..b881c14b9e92 100644
--- a/pkgs/by-name/ca/capstone/package.nix
+++ b/pkgs/by-name/ca/capstone/package.nix
@@ -4,16 +4,21 @@
   cmake,
   fetchFromGitHub,
   fixDarwinDylibNames,
+  pkgConfigCheckHook,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "capstone";
   version = "5.0.9";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "capstone-engine";
     repo = "capstone";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-uAiiKWKGjEATPE0Xc3g+aOLCz5ffIlDmf+7jaGwaZ4I=";
   };
 
@@ -31,6 +36,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  pkgConfigModules = [
+    "capstone"
+  ];
+  nativeInstallCheckInputs = [
+    pkgConfigCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
+
   meta = {
     description = "Advanced disassembly library";
     homepage = "http://www.capstone-engine.org";
