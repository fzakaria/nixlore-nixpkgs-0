From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] audit: enable checks
Date: Tue, 09 Sep 2025 16:45:27 +0000
Message-ID: <441506.patch.ef0f4c0c5f7f@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506/commits/ef0f4c0c5f7f16254e0c005b87587f326154f045
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 300be8438fd9..6fb35c7340ac 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace bindings/swig/src/auditswig.i \
       --replace-fail "/usr/include/linux/audit.h" \
                      "${linuxHeaders}/include/linux/audit.h"
+  ''
+  + lib.optionalString (enablePython && finalAttrs.finalPackage.doCheck) ''
+    patchShebangs auparse/test/auparse_test.py
   '';
 
   # https://github.com/linux-audit/audit-userspace/issues/474
@@ -98,6 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
     bashNonInteractive
   ];
 
+  doCheck = true;
+
   postInstall = ''
     installShellCompletion --bash init.d/audit.bash_completion
   '';
