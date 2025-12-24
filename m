From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jsonfmt: migrate to versionCheckHook
Date: Wed, 24 Dec 2025 19:58:30 +0000
Message-ID: <473915.patch.b86dacdb529b@nixpkgs.nixlore.dev>
In-Reply-To: <473915@nixpkgs.nixlore.dev>
References: <473915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473915/commits/b86dacdb529b7b8250307abe654ca8507edff75b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonfmt/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/js/jsonfmt/package.nix b/pkgs/by-name/js/jsonfmt/package.nix
index b44ada35049d..327028453c66 100644
--- a/pkgs/by-name/js/jsonfmt/package.nix
+++ b/pkgs/by-name/js/jsonfmt/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  jsonfmt,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -19,17 +18,15 @@ buildGoModule rec {
 
   vendorHash = "sha256-QcljmDsz5LsXfHaXNVBU7IIVVgkm3Vfnirchx5ZOMSg=";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   ldflags = [
     "-s"
     "-w"
     "-X=main.version=${version}"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = jsonfmt;
-    };
-  };
+  doInstallCheck = true;
 
   meta = {
     description = "Formatter for JSON files";
