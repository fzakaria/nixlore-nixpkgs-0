From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spec-kit: 0.0.90 -> 0.8.12
Date: Wed, 20 May 2026 21:15:14 +0000
Message-ID: <522387.patch.d2d20b6aeb28@nixpkgs.nixlore.dev>
In-Reply-To: <522387@nixpkgs.nixlore.dev>
References: <522387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522387/commits/d2d20b6aeb28f52e04017f421da0c66e11aa72be
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spec-kit/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spec-kit/package.nix b/pkgs/by-name/sp/spec-kit/package.nix
index 1c3d33667716..7b888df56925 100644
--- a/pkgs/by-name/sp/spec-kit/package.nix
+++ b/pkgs/by-name/sp/spec-kit/package.nix
@@ -2,18 +2,19 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  versionCheckHook,
   nix-update-script,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "spec-kit";
-  version = "0.0.90";
+  version = "0.8.12";
 
   src = fetchFromGitHub {
     owner = "github";
     repo = "spec-kit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ulAii6//DT9uqLxYk6qmX6dwWWjhuARbBmjH5u1YGGM=";
+    hash = "sha256-jQ2Mp6Ya1Bs/SYbmSEK3LoNtqjeHtJCgn3a7RMmokW8=";
   };
 
   pyproject = true;
@@ -31,6 +32,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
       platformdirs
       readchar
       truststore
+      json5
+      pyyaml
+      packaging
+      pathspec
     ]
     ++ httpx.optional-dependencies.socks;
 
@@ -38,6 +43,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "specify_cli"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
