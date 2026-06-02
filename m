From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nmap: fix static build
Date: Tue, 02 Jun 2026 04:19:48 +0000
Message-ID: <526970.patch.8b41c4f05570@nixpkgs.nixlore.dev>
In-Reply-To: <526970@nixpkgs.nixlore.dev>
References: <526970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526970/commits/8b41c4f055703fc69ae6582e68ebfa53d5bc05a9
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestion from @SandaruKasa

Co-authored-by: SandaruKasa <SandaruKasa@ya.ru>
---
 pkgs/by-name/nm/nmap/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index c4c3b232b87b..b3b8f59ef225 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  pkgsStatic,
   fetchurl,
   versionCheckHook,
   libpcap,
@@ -53,11 +54,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     pcre2
-    liblinear
     libssh2
     libpcap
     openssl
     zlib
+  ]
+  ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
+    # If we omit liblinear, nmap will build it from vendored sources, which they patch for broader
+    # platform support v.s. upstream liblinear (e.g. it supports static linking).
+    liblinear
   ];
 
   enableParallelBuilding = true;
@@ -70,6 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "-V";
   doInstallCheck = true;
 
+  passthru.tests = {
+    static = pkgsStatic.nmap;
+  };
+
   meta = {
     description = "Free and open source utility for network discovery and security auditing";
     homepage = "http://www.nmap.org";
