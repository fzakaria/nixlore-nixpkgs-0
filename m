From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pulseaudio: enable strictDeps
Date: Thu, 26 Nov 2026 11:41:28 +0000
Message-ID: <593585.patch.54dfe89fa059@nixpkgs.nixlore.dev>
In-Reply-To: <593585@nixpkgs.nixlore.dev>
References: <593585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593585/commits/54dfe89fa0592aa6f95a0cfc27df06de23f88556
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index a25d261b3a88..1ec84e02f8b5 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   libsndfile,
+  bashNonInteractive,
   libtool,
   makeWrapper,
   perlPackages,
@@ -123,6 +124,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libcap ];
 
   buildInputs = [
+    bashNonInteractive
     libtool
     libsndfile
     soxr
@@ -175,6 +177,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional zeroconfSupport avahi
   );
 
+  strictDeps = true;
+
   env =
     lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
       {
