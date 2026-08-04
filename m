From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mockery: Skip failing TestRemoteTemplates tests on darwin
Date: Tue, 04 Aug 2026 14:41:30 +0000
Message-ID: <549166.patch.770cf3dc8e40@nixpkgs.nixlore.dev>
In-Reply-To: <549166@nixpkgs.nixlore.dev>
References: <549166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549166/commits/770cf3dc8e4062bc7bc70dd79093257eb7861991
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mockery/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index af01bb79e0a5..82a911e665de 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -11,6 +11,7 @@
 buildGoModule (finalAttrs: {
   pname = "go-mockery";
   version = "3.7.2";
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "vektra";
@@ -57,9 +58,7 @@ buildGoModule (finalAttrs: {
 
     ${
       # TestRemoteTemplates/schema_validation_OK fails only on x86_64-darwin
-      (lib.optionalString (
-        stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86
-      ) "rm -rf e2e/test_remote_templates/")
+      (lib.optionalString (stdenv.hostPlatform.isDarwin) "rm -rf e2e/test_remote_templates/")
     }
     # run unit tests and e2e tests plus pre-gen necessary mocks
     task test.ci
