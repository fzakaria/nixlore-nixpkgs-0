From: "justin" <justin@randoneering.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silo: 2026-06-18T00-00-00Z -> 2026-08-04T00-00-00Z
Date: Thu, 06 Aug 2026 03:12:04 +0000
Message-ID: <549737.patch.931edcf50f46@nixpkgs.nixlore.dev>
In-Reply-To: <549737@nixpkgs.nixlore.dev>
References: <549737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549737/commits/931edcf50f463b23b5267b1cdbab6d8bfbb3fbe7
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silo/package.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
index 9056daea9b47..dd04f7c97a3b 100644
--- a/pkgs/by-name/si/silo/package.nix
+++ b/pkgs/by-name/si/silo/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  testers,
 }:
 let
   # The web client verifies that the server version is a valid datetime string:
@@ -29,34 +30,21 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "silo";
-  version = "2026-06-18T00-00-00Z";
+  version = "2026-08-04T00-00-00Z";
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "minio";
     tag = "RELEASE.${finalAttrs.version}";
-    hash = "sha256-TwuqWof8FozryQoZt1lybw7z8z8E3Ose4jbKZ0To2lk=";
+    hash = "sha256-F5gyhSBVH4RUoOyo+8UQ0RXuraXkGVO/mGkuFIi0hoc=";
   };
 
-  vendorHash = "sha256-rewz3Sez/01iWGCEhMVmcVnIxxjgBzmeUyMqFi6s4mc=";
+  vendorHash = "sha256-gDcO0q6beKEGSs6MM/C3iKC2+eFk1o6Ug5KLMmK12ek=";
 
   subPackages = [ "." ];
 
   env.CGO_ENABLED = 0;
 
-  # nixpkgs go_1_26 pinned to 1.26.3; pgsty/minio's go.mod says go 1.26.4.
-  # Step down to 1.26.3 to use the available toolchain. If pgsty/minio
-  # genuinely needs 1.26.4 features, we can replace this with one of:
-  #   - Go toolchain auto-switch: prePatch GOTOOLCHAIN=go1.26.4+auto
-  #     (fails inside Nix sandbox since GOPROXY=off blocks toolchain download)
-  #   - Override go: buildGoModule.override { go = go_1_26.overrideAttrs ... }
-  #     (compile go 1.26.4 from source, ~5–10 min)
-  #   - Wait for nixpkgs to bump go_1_26 past 1.26.4
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace-fail "go 1.26.4" "go 1.26.3"
-  '';
-
   tags = [ "kqueue" ];
 
   ldflags =
@@ -76,6 +64,11 @@ buildGoModule (finalAttrs: {
     ln -s "$out/bin/minio" "$out/bin/silo"
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    version = "RELEASE.${finalAttrs.version}";
+  };
+
   meta = {
     description = "Community-maintained fork of MinIO packaged as silo";
     homepage = "https://github.com/pgsty/minio";
