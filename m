From: "Peter Hansson" <peter.hansson17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kftray: 0.27.30 -> 0.27.33
Date: Tue, 22 Sep 2026 21:49:50 +0000
Message-ID: <566014.patch.fa6368b2f1bb@nixpkgs.nixlore.dev>
In-Reply-To: <566014@nixpkgs.nixlore.dev>
References: <566014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566014/commits/fa6368b2f1bbba3eb0cf9220b1d31d09cced8eef
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kf/kftray/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
index 378d2a28466d..055222b8c6c3 100644
--- a/pkgs/by-name/kf/kftray/package.nix
+++ b/pkgs/by-name/kf/kftray/package.nix
@@ -18,6 +18,7 @@
   rustPlatform,
   stdenv,
   webkitgtk_4_1,
+  nix-update-script,
 }:
 let
   pnpm = pnpm_10;
@@ -25,7 +26,7 @@ in
 stdenv.mkDerivation (
   finalAttrs:
   let
-    cargoHash = finalAttrs.cargoDeps.hash or "sha256-08k5hhMV2YRKNz/Zp+b0WhUVHYRlX7Rhb3xFQefOTw0=";
+    cargoHash = finalAttrs.cargoDeps.hash or "sha256-cbNTUQ7HkpEjWYGyzrcFXtwzEc+uAMWxzxEhqlXuCUs=";
     kftrayBinaries = rustPlatform.buildRustPackage {
       pname = "kftray-binaries";
       cargoBuildFlags = [
@@ -54,13 +55,13 @@ stdenv.mkDerivation (
   in
   {
     pname = "kftray";
-    version = "0.27.30";
+    version = "0.27.33";
 
     src = fetchFromGitHub {
       owner = "hcavarsan";
       repo = "kftray";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-PELLoATb8T2jXhiUItVhX+cOd1JCXFRgLUagRa8LOFo=";
+      hash = "sha256-1lVTrtiM/P27GlU5jQ7GcLOUEmXU2T/O7grx4c0MJNY=";
     };
 
     cargoRoot = "./";
@@ -78,7 +79,7 @@ stdenv.mkDerivation (
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-LdhXmxdorRsMrX+hMtAbt9NiBW1opO2424bpj+J/c8E=";
+      hash = "sha256-FIfQZ5OknSFvaDZ3MbW8+36aAsjJrU+5irN2vaLpS54=";
     };
 
     buildInputs = [
@@ -160,6 +161,10 @@ stdenv.mkDerivation (
     strictDeps = true;
     __structuredAttrs = true;
 
+    passthru = {
+      updateScript = nix-update-script { };
+    };
+
     meta = {
       description = "Kubectl port-forward manager";
       homepage = "https://github.com/hcavarsan/kftray";
