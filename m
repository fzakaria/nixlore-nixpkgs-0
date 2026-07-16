From: "Maxime Brunet" <maxime@cohere.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tflint: 0.61.0 -> 0.63.1
Date: Thu, 16 Jul 2026 22:08:37 +0000
Message-ID: <542731.patch.8d58ce5b3370@nixpkgs.nixlore.dev>
In-Reply-To: <542731@nixpkgs.nixlore.dev>
References: <542731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542731/commits/8d58ce5b337053bd0e7fd1c617c15edbe156448f
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tflint/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tf/tflint/package.nix b/pkgs/by-name/tf/tflint/package.nix
index a81576d77f10..60e54d9f4ee8 100644
--- a/pkgs/by-name/tf/tflint/package.nix
+++ b/pkgs/by-name/tf/tflint/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
   runCommand,
@@ -10,21 +10,23 @@
   symlinkJoin,
 }:
 
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "tflint";
-  version = "0.61.0";
+  version = "0.63.1";
 
   src = fetchFromGitHub {
     owner = "terraform-linters";
     repo = "tflint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j2bP3McVCxtVEVQYs3mHWFtmUTKDIEd5aU4I/6W/Pns=";
+    hash = "sha256-HFzifDEhwr9C/A8xNMyF7k3qbKkpBLLJWXpcIbvTo6Y=";
   };
 
-  vendorHash = "sha256-R4NmHSyay0FGpOSMNPbXWxNJFH3lhyWxGeJsNefkBrc=";
+  vendorHash = "sha256-73JuhXBVjCHYPcEyGsBlJZG4EVEf5zF0Hm5Nkrc/yJk=";
 
   doCheck = false;
 
+  env.CGO_ENABLED = 0;
+
   subPackages = [ "." ];
 
   ldflags = [
