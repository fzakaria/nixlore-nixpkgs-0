From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libelf: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 10:45:20 +0000
Message-ID: <593550.patch.08510ee400ee@nixpkgs.nixlore.dev>
In-Reply-To: <593550@nixpkgs.nixlore.dev>
References: <593550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593550/commits/08510ee400ee2d5ce7ffe50c409c935cc5976c08
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libelf/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libelf/package.nix b/pkgs/by-name/li/libelf/package.nix
index 173c72371e64..8f0e15788662 100644
--- a/pkgs/by-name/li/libelf/package.nix
+++ b/pkgs/by-name/li/libelf/package.nix
@@ -6,6 +6,7 @@
   gettext,
   freebsd,
   netbsd,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -68,6 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
     # the test and allows `configure` to detect clang properly.
     ++ [ autoreconfHook ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "ELF object file access library";
 
@@ -77,5 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     platforms = lib.platforms.all;
     maintainers = [ ];
+    pkgConfigModules = [ "libelf" ];
   };
 })
