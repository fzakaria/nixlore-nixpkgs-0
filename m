From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-isns: enable strictDeps, structuredAttrs, modernize
Date: Thu, 10 Dec 2026 00:03:15 +0000
Message-ID: <600105.patch.e5bcb83a0c1d@nixpkgs.nixlore.dev>
In-Reply-To: <600105@nixpkgs.nixlore.dev>
References: <600105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600105/commits/e5bcb83a0c1d8cdb33d04ec75655c0a06f0f6e3f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210000315.8LUXegEbvtHj6YLPIXtBXTFlFT3M8zyG-chvaWb4jKo@z>

---
 pkgs/by-name/op/open-isns/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/open-isns/package.nix b/pkgs/by-name/op/open-isns/package.nix
index 0aafe0d6ee35..c51cad17208e 100644
--- a/pkgs/by-name/op/open-isns/package.nix
+++ b/pkgs/by-name/op/open-isns/package.nix
@@ -6,8 +6,9 @@
   ninja,
   openssl,
   fetchFromGitHub,
+  versionCheckHook,
+  testers,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-isns";
   version = "0.103";
@@ -15,8 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "open-isns";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-buqQMsoxRCbWiBDq0XAg93J7bjbdxeIernV8sDVxCAA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-buqQMsoxRCbWiBDq0XAg93J7bjbdxeIernV8sDVxCAA=";
   };
 
   # The location of /var/lib is not made configurable in the meson.build file
@@ -31,6 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   propagatedBuildInputs = [ openssl ];
+
+  strictDeps = true;
+
   outputs = [
     "out"
     "lib"
@@ -41,15 +45,24 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [ "--enable-shared" ];
 
   mesonFlags = [
-    "-Dslp=disabled" # openslp is not maintained and labeled unsafe
-    "-Dsystemddir=${placeholder "out"}/lib/systemd"
+    (lib.mesonEnable "slp" false) # openslp is not maintained and labeled unsafe
+    (lib.mesonOption "systemddir" "${placeholder "out"}/lib/systemd")
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/isnsadm";
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "iSNS server and client for Linux";
     license = lib.licenses.lgpl21Only;
     homepage = "https://github.com/open-iscsi/open-isns";
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.markuskowa ];
+    pkgConfigModules = [ "libisns" ];
   };
 })
