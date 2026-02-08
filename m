From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] package-version-server: 0.0.7 -> 0.0.10
Date: Sun, 08 Feb 2026 22:05:56 +0000
Message-ID: <488506.patch.f289dad0cf3d@nixpkgs.nixlore.dev>
In-Reply-To: <488506@nixpkgs.nixlore.dev>
References: <488506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488506/commits/f289dad0cf3daf4b5a0b25c915b7b3545b2dd885
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/package-version-server/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/package-version-server/package.nix b/pkgs/by-name/pa/package-version-server/package.nix
index 7b97fbdccd6b..abc5c11d75d3 100644
--- a/pkgs/by-name/pa/package-version-server/package.nix
+++ b/pkgs/by-name/pa/package-version-server/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "package-version-server";
-  version = "0.0.7";
+  version = "0.0.10";
 
   src = fetchFromGitHub {
     owner = "zed-industries";
     repo = "package-version-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/YyJ8+tKrNKVrN+F/oHgtExBBRatIIOvWr9mAyTHA3E=";
+    hash = "sha256-1+7oqWiJd7AZUlaDGYRtR1lyenrlhyaaGeWufW9lPUU=";
   };
 
-  cargoHash = "sha256-/t1GPdb/zXe0pKeG/A4FKjKFFZ0zy2nT2PV8nxenKXc=";
+  cargoHash = "sha256-AOE0fs3QK8vTIMOIxMg6SooDSQVtqFdB0tF3S88J7Ew=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -28,7 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  doCheck = lib.versionAtLeast finalAttrs.version "0.0.8";
+  # Needs https://github.com/zed-industries/package-version-server/pull/2 to be merged
+  doCheck = false;
 
   meta = {
     description = "Language server that handles hover information in package.json files";
