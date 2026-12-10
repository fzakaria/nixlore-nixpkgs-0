From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mautrix-meta: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:49 +0000
Message-ID: <600133.patch.26ecc197209f@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/26ecc197209f17ce18c9ad9bd7eddf60b7a3cfa1
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is now checked with versionCheckHook instead of passthru.tests.version.
---
 pkgs/by-name/ma/mautrix-meta/package.nix | 55 ++++++------------------
 1 file changed, 12 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 024836a15010..0300ba3c5d21 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -1,12 +1,7 @@
 {
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
   lib,
+  mkMautrixBridge,
   nixosTests,
-  olm,
-  testers,
-  mautrix-meta,
   # This option enables the use of an experimental pure-Go implementation of the
   # Olm protocol instead of libolm for end-to-end encryption. Using goolm is not
   # recommended by the mautrix developers, but they are interested in people
@@ -15,53 +10,28 @@
   withGoolm ? false,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge {
   pname = "mautrix-meta";
   version = "26.11";
   tag = "v0.2611.0";
+  hash = "sha256-cyA8zi+jrOC6SCRXSb2RNmqpZkpVzXShrHnCCoxPwJs=";
+  vendorHash = "sha256-sootqoQ0F6TjYnWYbXws2Nu6puCTA31oEtBN8F7lkQ8=";
+
+  inherit withGoolm;
 
   subPackages = [
     "cmd/mautrix-meta"
     "cmd/mautrix-instagram"
   ];
 
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "meta";
-    inherit (finalAttrs) tag;
-    hash = "sha256-cyA8zi+jrOC6SCRXSb2RNmqpZkpVzXShrHnCCoxPwJs=";
-  };
-
-  buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional withGoolm "goolm";
-
-  vendorHash = "sha256-sootqoQ0F6TjYnWYbXws2Nu6puCTA31oEtBN8F7lkQ8=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  passthru = {
-    tests = {
-      inherit (nixosTests)
-        mautrix-meta-postgres
-        mautrix-meta-sqlite
-        ;
-
-      version = testers.testVersion {
-        package = mautrix-meta;
-        version = "v${finalAttrs.version}";
-      };
-    };
-
-    updateScript = nix-update-script { };
+  passthru.tests = {
+    inherit (nixosTests)
+      mautrix-meta-postgres
+      mautrix-meta-sqlite
+      ;
   };
 
   meta = {
-    homepage = "https://github.com/mautrix/meta";
     description = "Matrix-Meta puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
@@ -69,6 +39,5 @@ buildGoModule (finalAttrs: {
       sumnerevans
       logn
     ];
-    mainProgram = "mautrix-meta";
   };
-})
+}
