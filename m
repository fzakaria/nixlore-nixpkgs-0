From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-isns: enable strictDeps, structuredAttrs, modernize
Date: Thu, 10 Dec 2026 00:03:15 +0000
Message-ID: <600105.patch.8818a2464928@nixpkgs.nixlore.dev>
In-Reply-To: <600105@nixpkgs.nixlore.dev>
References: <600105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600105/commits/8818a2464928388f62dc64fa8be6f4daf579c9db
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-isns/package.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/open-isns/package.nix b/pkgs/by-name/op/open-isns/package.nix
index 0aafe0d6ee35..d05f1be22cda 100644
--- a/pkgs/by-name/op/open-isns/package.nix
+++ b/pkgs/by-name/op/open-isns/package.nix
@@ -6,17 +6,19 @@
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
 
+
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "open-isns";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-buqQMsoxRCbWiBDq0XAg93J7bjbdxeIernV8sDVxCAA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-buqQMsoxRCbWiBDq0XAg93J7bjbdxeIernV8sDVxCAA=";
   };
 
   # The location of /var/lib is not made configurable in the meson.build file
@@ -31,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   propagatedBuildInputs = [ openssl ];
+
+  strictDeps = true;
+
   outputs = [
     "out"
     "lib"
@@ -41,15 +46,24 @@ stdenv.mkDerivation (finalAttrs: {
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
