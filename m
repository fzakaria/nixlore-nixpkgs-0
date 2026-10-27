From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-csp-collector: 0.0.24 -> 0.0.27
Date: Tue, 27 Oct 2026 10:14:02 +0000
Message-ID: <579608.patch.5d4b094142cb@nixpkgs.nixlore.dev>
In-Reply-To: <579608@nixpkgs.nixlore.dev>
References: <579608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579608/commits/5d4b094142cb06eab1d8475cc1ab4c239629458d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jacobbednarz/go-csp-collector/compare/v0.0.24...v0.0.27

Changelog: https://github.com/jacobbednarz/go-csp-collector/blob/v0.0.27/CHANGELOG.md
---
 pkgs/by-name/go/go-csp-collector/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-csp-collector/package.nix b/pkgs/by-name/go/go-csp-collector/package.nix
index bb4f6aedc485..3449dd162b77 100644
--- a/pkgs/by-name/go/go-csp-collector/package.nix
+++ b/pkgs/by-name/go/go-csp-collector/package.nix
@@ -9,16 +9,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "go-csp-collector";
-  version = "0.0.24";
+  version = "0.0.27";
 
   src = fetchFromGitHub {
     owner = "jacobbednarz";
     repo = "go-csp-collector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j5oYcH0u0/Et5235GVQVxor2HqUX3mfE0ALe2jn/OW0=";
+    hash = "sha256-h9CtMzHOQj2ev/9rx8DvdskH7SK31S7i43uezYoHZI8=";
   };
 
-  vendorHash = "sha256-IxUhINd7nRMppbGRaZuJi6SiOdeTOmkEIcBddY5s4Oc=";
+  vendorHash = "sha256-aIvIHFCucqJqGF0EcuJ9lJ2xUM/MvQs4UExSQvphCuE=";
 
   ldflags = [
     "-s"
@@ -32,6 +32,7 @@ buildGo127Module (finalAttrs: {
       --replace-fail "/usr/local/bin/go-csp-collector" "$out/bin/go-csp-collector"
   '';
 
+  __darwinAllowLocalNetworking = true;
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-version";
