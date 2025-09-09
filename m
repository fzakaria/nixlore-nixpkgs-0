From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] audit: clean up passthru.tests
Date: Tue, 09 Sep 2025 16:45:29 +0000
Message-ID: <441506.patch.c0e0f97a5dcb@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506/commits/c0e0f97a5dcb60f585f6907ebd247bc2ce99db8e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 8a542b78cc8b..de2e23f47a5b 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -9,7 +9,6 @@
   linuxHeaders,
   python3,
   swig,
-  pkgsCross,
   libcap_ng,
   installShellFiles,
 
@@ -17,9 +16,13 @@
   # configure script tries executing python to gather info instead of relying on
   # python3-config exclusively
   enablePython ? stdenv.hostPlatform == stdenv.buildPlatform,
+
+  # passthru
   nix-update-script,
   testers,
   nixosTests,
+  pkgsStatic ? { }, # CI has allowVariants = false, in which case pkgsMusl would not be passed. So, instead add a default here.
+  pkgsMusl ? { },
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "audit";
@@ -108,7 +111,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
     tests = {
-      musl = pkgsCross.musl64.audit;
+      musl = pkgsMusl.audit or null;
+      static = pkgsStatic.audit or null;
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       audit = nixosTests.audit;
     };
