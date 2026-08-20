From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runitor: modernize
Date: Thu, 20 Aug 2026 02:49:15 +0000
Message-ID: <554568.patch.ea98d1a37e6b@nixpkgs.nixlore.dev>
In-Reply-To: <554568@nixpkgs.nixlore.dev>
References: <554568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554568/commits/ea98d1a37e6b68afd58022e6f71afb7ba2af7af5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ru/runitor/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ru/runitor/package.nix b/pkgs/by-name/ru/runitor/package.nix
index 7709d8c20ccf..671550c979b1 100644
--- a/pkgs/by-name/ru/runitor/package.nix
+++ b/pkgs/by-name/ru/runitor/package.nix
@@ -2,33 +2,32 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  runitor,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "runitor";
   version = "1.4.1";
-  vendorHash = "sha256-SYYAAtuWt/mTmZPBilYxf2uZ6OcgeTnobYiye47i8mI=";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bdd";
     repo = "runitor";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-y4wIfal8aiVD5ZoRF6GnYUGRssBLMOPSWa40+3OU4y0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y4wIfal8aiVD5ZoRF6GnYUGRssBLMOPSWa40+3OU4y0=";
   };
 
+  vendorHash = "sha256-SYYAAtuWt/mTmZPBilYxf2uZ6OcgeTnobYiye47i8mI=";
+
   ldflags = [
     "-s"
-    "-w"
     "-X main.Version=v${finalAttrs.version}"
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = runitor;
-    command = "runitor -version";
-    version = "v${finalAttrs.version}";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
 
   # Unit tests require binding to local addresses for listening sockets.
   __darwinAllowLocalNetworking = true;
