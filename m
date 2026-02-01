From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mockgen: modernize
Date: Sun, 01 Feb 2026 22:59:11 +0000
Message-ID: <486075.patch.f16b566f1230@nixpkgs.nixlore.dev>
In-Reply-To: <486075@nixpkgs.nixlore.dev>
References: <486075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486075/commits/f16b566f1230cd9f269dcaf87a2927f20de2c0f9
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to `finalAttrs`
- Replace `rev` and `sha256` in fetcher with `tag` and `hash`, respectively
- Set `main.commit` LD flag to source revision instead of "unknown"
---
 pkgs/by-name/mo/mockgen/package.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mo/mockgen/package.nix b/pkgs/by-name/mo/mockgen/package.nix
index 91359b62d370..83ecf88bd1f2 100644
--- a/pkgs/by-name/mo/mockgen/package.nix
+++ b/pkgs/by-name/mo/mockgen/package.nix
@@ -2,8 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
-  testers,
-  mockgen,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -13,8 +12,8 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "uber-go";
     repo = "mock";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gYUL+ucnKQncudQDcRt8aDqM7xE5XSKHh4X0qFrvfGs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gYUL+ucnKQncudQDcRt8aDqM7xE5XSKHh4X0qFrvfGs=";
   };
 
   vendorHash = "sha256-Cf7lKfMuPFT/I1apgChUNNCG2C7SrW7ncF8OusbUs+A=";
@@ -26,18 +25,12 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-X=main.version=${finalAttrs.version}"
     "-X=main.date=1970-01-01T00:00:00Z"
-    "-X=main.commit=unknown"
+    "-X=main.commit=${finalAttrs.src.rev}"
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = mockgen;
-    command = "mockgen -version";
-    version = ''
-      v${finalAttrs.version}
-      Commit: unknown
-      Date: 1970-01-01T00:00:00Z
-    '';
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
 
   meta = {
     description = "Mocking framework for the Go programming language";
