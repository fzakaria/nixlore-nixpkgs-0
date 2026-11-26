From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vamp-plugin-sdk: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 17:17:32 +0000
Message-ID: <593725.patch.7c4cc2499caa@nixpkgs.nixlore.dev>
In-Reply-To: <593725@nixpkgs.nixlore.dev>
References: <593725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593725/commits/7c4cc2499caae8df03640649296f7fd1a2cfbc29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vamp-plugin-sdk/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/va/vamp-plugin-sdk/package.nix b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
index 382fe6edc893..fcdab6119e3f 100644
--- a/pkgs/by-name/va/vamp-plugin-sdk/package.nix
+++ b/pkgs/by-name/va/vamp-plugin-sdk/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   pkg-config,
   libsndfile,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--old-file=test";
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -41,5 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "vamp"
+      "vamp-sdk"
+      "vamp-hostsdk"
+    ];
   };
 })
