From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.phonopy: 3.4.0 -> 3.5.1
Date: Thu, 07 May 2026 03:57:46 +0000
Message-ID: <517525.patch.742fcd39e9b0@nixpkgs.nixlore.dev>
In-Reply-To: <517525@nixpkgs.nixlore.dev>
References: <517525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517525/commits/742fcd39e9b0ca4dafa319dcb63e241f50e2ace4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/phonopy/phonopy/compare/v3.4.0...v3.5.1

Changelog: http://phonopy.github.io/phonopy/changelog.html
---
 pkgs/development/python-modules/phonopy/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phonopy/default.nix b/pkgs/development/python-modules/phonopy/default.nix
index b178b881c0c1..1f3fd633936f 100644
--- a/pkgs/development/python-modules/phonopy/default.nix
+++ b/pkgs/development/python-modules/phonopy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -24,14 +25,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "phonopy";
-  version = "3.4.0";
+  version = "3.5.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "phonopy";
     repo = "phonopy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pCBCZzVSthExY6NhmQKyGj7aFgvHLyztUToYGL4Y3Jo=";
+    hash = "sha256-P5anv0bg+L5dUdmZBECPNLa1AzjB782s8IfZCun7pN4=";
   };
 
   postPatch = ''
@@ -61,6 +63,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Prevents 'Fatal Python error: Aborted' on darwin during checkPhase
+    MPLBACKEND = "Agg";
+  };
+
   # prevent pytest from importing local directory
   preCheck = ''
     rm -r phonopy
