From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] hwloc: add versionCheckHook
Date: Tue, 24 Nov 2026 13:14:47 +0000
Message-ID: <592563.patch.2f92312a5a79@nixpkgs.nixlore.dev>
In-Reply-To: <592563@nixpkgs.nixlore.dev>
References: <592563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592563/commits/2f92312a5a79b375bc4b6da123fba2a1b70f9ca3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwloc/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hw/hwloc/package.nix b/pkgs/by-name/hw/hwloc/package.nix
index 74d05dc9ee54..4496776b6dc5 100644
--- a/pkgs/by-name/hw/hwloc/package.nix
+++ b/pkgs/by-name/hw/hwloc/package.nix
@@ -15,6 +15,7 @@
   config,
   enableCuda ? config.cudaSupport,
   cudaPackages,
+  versionCheckHook,
   testers,
 }:
 
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Although we use a tagged version upstream has rc/alpha tags set.
-  # This fixes the contents of hwloc.pc
+  # This fixes the contents of hwloc.pc / the output of --version
   postPatch = ''
     sed -i -e 's/greek=.*/greek=/' -e 's/snapshot=1/snapshot=0/' VERSION
   '';
@@ -91,6 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/hwloc-info";
+
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   __structuredAttrs = true;
