From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] boxfort: declare passthru test for pkg-config modules
Date: Mon, 19 Oct 2026 12:36:24 +0000
Message-ID: <575983.patch.5f4ce1f18120@nixpkgs.nixlore.dev>
In-Reply-To: <575983@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983/commits/5f4ce1f18120fcb56fccd0fe220c24b93de3d9ae
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxfort/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index 530ab67e736b..71cb4b13e742 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -7,6 +7,7 @@
   ninja,
   python3Packages,
   gitMinimal,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A79IDBDo/pX03aEaXZbmNW+0k/TTtpT1e6HZsLz8I+E=";
   };
 
+  postPatch = ''
+    # provide the correct version to the pc file
+    substituteInPlace meson.build \
+      --replace-fail "'0.0.1'," "'${finalAttrs.version}',"
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -43,10 +50,17 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "Convenient & cross-platform sandboxing C library";
     homepage = "https://github.com/Snaipe/BoxFort";
     license = lib.licenses.mit;
+    pkgConfigModules = [ "boxfort" ];
     maintainers = with lib.maintainers; [
       sigmanificient
       thesola10
