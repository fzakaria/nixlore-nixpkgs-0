From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula: add PKCS#11 support with passthru tests
Date: Sun, 07 Dec 2025 15:31:57 +0000
Message-ID: <468705.patch.41bacab8f780@nixpkgs.nixlore.dev>
In-Reply-To: <468705@nixpkgs.nixlore.dev>
References: <468705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468705/commits/41bacab8f780dd836d644d2f68c253bfe1daa53a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PKCS#11 support is disabled by default because upstream does not default
to CGO_ENABLED=1. Since using CGO is the default in nixpkgs, allow
disabling it for a static build. Still build a dynamic binary (with
PKCS#11 support) by default for compatibility.

Run all the Nebula tests (including builtin e2e tests, which all pass)
as a passthru test.

(cherry picked from commit aefc82b9c184f1e4a927327fa6eab11e8c93fea9)
---
 pkgs/by-name/ne/nebula/package.nix | 35 +++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
index a14f18fa80be..602a71348a75 100644
--- a/pkgs/by-name/ne/nebula/package.nix
+++ b/pkgs/by-name/ne/nebula/package.nix
@@ -3,16 +3,17 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  withPkcs11 ? true,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "nebula";
   version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "slackhq";
     repo = "nebula";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-p/2A1ZTBUPvrA8eAgLxjR7NSAfiIEkDcjX0Db8dCmfQ=";
   };
 
@@ -23,9 +24,33 @@ buildGoModule rec {
     "cmd/nebula-cert"
   ];
 
-  ldflags = [ "-X main.Build=${version}" ];
+  tags = lib.optional withPkcs11 "pkcs11";
+
+  ldflags = [ "-X main.Build=${finalAttrs.version}" ];
+
+  checkFlags = [
+    "-v"
+  ]
+  ++ lib.optionals withPkcs11 [
+    "-tags"
+    "pkcs11"
+  ];
+
+  env = lib.optionalAttrs (!withPkcs11) {
+    CGO_ENABLED = 0;
+  };
 
   passthru.tests = {
+    e2e = finalAttrs.finalPackage.overrideAttrs (prev: {
+      # go test picks up all the tests if we do not limit the subpackages built
+      subPackages = [ ];
+
+      # Also run the e2e tests.
+      postCheck = ''
+        make e2ev
+      '';
+    });
+
     inherit (nixosTests.nebula)
       connectivity
       reload
@@ -50,11 +75,11 @@ buildGoModule rec {
       parts.
     '';
     homepage = "https://github.com/slackhq/nebula";
-    changelog = "https://github.com/slackhq/nebula/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/slackhq/nebula/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       Br1ght0ne
       numinit
     ];
   };
-}
+})
