From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hayabusa: unstable-2023-11-29 -> 0.3.6
Date: Tue, 22 Jul 2025 09:59:30 +0000
Message-ID: <427407.patch.a8a617df8681@nixpkgs.nixlore.dev>
In-Reply-To: <427407@nixpkgs.nixlore.dev>
References: <427407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427407/commits/a8a617df86819d2d63330d83ddb34a1563b94bd0
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayabusa/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa/package.nix b/pkgs/by-name/ha/hayabusa/package.nix
index 807f27e719e8..6cd5485bc880 100644
--- a/pkgs/by-name/ha/hayabusa/package.nix
+++ b/pkgs/by-name/ha/hayabusa/package.nix
@@ -7,19 +7,19 @@
   vulkan-loader,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hayabusa";
-  version = "unstable-2023-11-29";
+  version = "0.3.6";
 
   src = fetchFromGitHub {
     owner = "notarin";
     repo = "hayabusa";
-    rev = "306167c632173f6633e51c5610fe32af7718ec25";
-    hash = "sha256-e2zoVIhxcE9cUypi8Uzz3YZe2JvIaEVuWOGpqHVtxn8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GSyauhVDWsiTOKdH09pz9y3pkiMzvtDNqd+izXtHQG8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-wWJIZRiDK32uGroIG36QvRSvPw18nFGfp7OI7VNhCWE=";
+  cargoHash = "sha256-Ioql3gKKOZB9J/97m5IsCtpxAyqH3eXHH6Cnrb9962g=";
 
   enableParallelBuilding = true;
 
@@ -33,12 +33,12 @@ rustPlatform.buildRustPackage {
   ];
 
   postPatch = ''
-    substituteInPlace src/daemon/hayabusa.service \
-      --replace "/usr/local" "$out"
+    substituteInPlace distribution/hayabusa.service \
+      --replace-fail "/usr/local" "$out"
   '';
 
   postInstall = ''
-    install -Dm444 src/daemon/hayabusa.service -t $out/lib/systemd/system/
+    install -Dm444 distribution/hayabusa.service -t $out/lib/systemd/system/
   '';
 
   meta = {
@@ -49,4 +49,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "hayabusa";
     platforms = lib.platforms.linux;
   };
-}
+})
