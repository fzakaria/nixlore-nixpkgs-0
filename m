From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffuf: 2.2.1 -> 2.3.0
Date: Sun, 13 Sep 2026 08:20:03 +0000
Message-ID: <562823.patch.e9636f22dcc2@nixpkgs.nixlore.dev>
In-Reply-To: <562823@nixpkgs.nixlore.dev>
References: <562823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562823/commits/e9636f22dcc2b46efc18e4bdd8be07db6f170bd1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ffuf/ffuf/releases/tag/v2.3.0
---
 pkgs/by-name/ff/ffuf/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ff/ffuf/package.nix b/pkgs/by-name/ff/ffuf/package.nix
index 6ee6b5defded..a9126d473022 100644
--- a/pkgs/by-name/ff/ffuf/package.nix
+++ b/pkgs/by-name/ff/ffuf/package.nix
@@ -7,21 +7,21 @@
 
 buildGoModule (finalAttrs: {
   pname = "ffuf";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "ffuf";
     repo = "ffuf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xN7FxxxIpkaGlfBgs0RwEPlzo/HLMfioC6MAMVP2su8=";
+    hash = "sha256-bnxpfomvih4/SVs7aqVICsW9AML/E8LODP+peg7x64M=";
   };
 
   vendorHash = "sha256-SrC6Q7RKf+gwjJbxSZkWARw+kRtkwVv1UJshc/TkNdc=";
 
   ldflags = [
     "-s"
-    "-X github.com/ffuf/ffuf/v${(lib.versions.major finalAttrs.version)}/pkg/ffuf.VERSION=${finalAttrs.version}"
-    "-X github.com/ffuf/ffuf/v${(lib.versions.major finalAttrs.version)}/pkg/ffuf.VERSION_APPENDIX="
+    "-X=github.com/ffuf/ffuf/v${(lib.versions.major finalAttrs.version)}/pkg/ffuf.VERSION=${finalAttrs.version}"
+    "-X=github.com/ffuf/ffuf/v${(lib.versions.major finalAttrs.version)}/pkg/ffuf.VERSION_APPENDIX="
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -30,6 +30,11 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "-V";
 
+  checkFlags = [
+    # These integration tests require a local server
+    "-skip=^(TestE2E_JSONOutput|TestE2E_DefaultMatcher|TestE2E_MatcherSuppressesDefault)$"
+  ];
+
   meta = {
     description = "Tool for web fuzzing";
     longDescription = ''
