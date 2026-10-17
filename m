From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] librist: move cmocka to checkInputs
Date: Sat, 17 Oct 2026 14:15:57 +0000
Message-ID: <575279.patch.7eb106dd0c23@nixpkgs.nixlore.dev>
In-Reply-To: <575279@nixpkgs.nixlore.dev>
References: <575279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575279/commits/7eb106dd0c2397139c1dc799b67ee84ae56d0d36
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librist/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 4daa608a2d90..933016b3a47e 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -40,12 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
   };
 
+  mesonFlags = lib.mapAttrsToList lib.mesonBool {
+    test = finalAttrs.finalPackage.doCheck;
+  };
+
   buildInputs = [
     cjson
-    cmocka
     mbedtls
   ];
 
+  checkInputs = [ cmocka ];
+  # needs disabledTest support
+  doCheck = false;
+
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
