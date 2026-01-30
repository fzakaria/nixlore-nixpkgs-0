From: "Tomuus" <tomasz1.mrozinski@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libkrun: 1.15.1 -> 1.17.0
Date: Fri, 30 Jan 2026 17:35:33 +0000
Message-ID: <485411.patch.87663eedf66d@nixpkgs.nixlore.dev>
In-Reply-To: <485411@nixpkgs.nixlore.dev>
References: <485411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485411/commits/87663eedf66d74599f90865ebf1001a9f3dd23ee
X-GitHub-Login: Tomuus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
index 11c96a659b8d..4630a6fb1926 100644
--- a/pkgs/by-name/li/libkrun/package.nix
+++ b/pkgs/by-name/li/libkrun/package.nix
@@ -17,6 +17,7 @@
   withNet ? false,
   withGpu ? false,
   withSound ? false,
+  withInput ? false,
   withTimesync ? false,
   variant ? null,
 }:
@@ -32,13 +33,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkrun" + lib.optionalString (variant != null) "-${variant}";
-  version = "1.15.1";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "libkrun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VhlFyYJ/TH12I3dUq0JTus60rQEJq5H4Pm1puCnJV5A=";
+    hash = "sha256-6HBSL5Zu29sDoEbZeQ6AsNIXUcqXVVGMk0AR2X6v1yU=";
   };
 
   outputs = [
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-dK3V7HCCvTqmQhB5Op2zmBPa9FO3h9gednU9tpQk+1U=";
+    hash = "sha256-UIzbtBJH6aivoIxko1Wxdod/jUN44pERX9Hd+v7TC3Q=";
   };
 
   # Make sure libkrunfw can be found by dlopen()
@@ -88,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withNet "NET=1"
   ++ lib.optional withGpu "GPU=1"
   ++ lib.optional withSound "SND=1"
+  ++ lib.optional withInput "INPUT=1"
   ++ lib.optional withTimesync "TIMESYNC=1"
   ++ lib.optional (variant == "sev") "SEV=1"
   ++ lib.optional (variant == "tdx") "TDX=1";
