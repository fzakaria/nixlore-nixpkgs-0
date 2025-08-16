From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hayabusa: 0.1.0 -> 0.3.9
Date: Sat, 16 Aug 2025 23:33:19 +0000
Message-ID: <434335.patch.60eb311cb829@nixpkgs.nixlore.dev>
In-Reply-To: <434335@nixpkgs.nixlore.dev>
References: <434335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434335/commits/60eb311cb829efe4e09f44511302490db0e896cf
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayabusa/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa/package.nix b/pkgs/by-name/ha/hayabusa/package.nix
index 95cfcb1cb8be..fc777a4bb048 100644
--- a/pkgs/by-name/ha/hayabusa/package.nix
+++ b/pkgs/by-name/ha/hayabusa/package.nix
@@ -14,11 +14,11 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "notarin";
     repo = "hayabusa";
-    rev = "306167c632173f6633e51c5610fe32af7718ec25";
-    hash = "sha256-e2zoVIhxcE9cUypi8Uzz3YZe2JvIaEVuWOGpqHVtxn8=";
+    rev = "1d6b8cfd301d60ff9f6946970b51818c036083b0";
+    hash = "sha256-w9vXC7L7IP4QLPFS1IgPOKSm7fT7W0R+NsHTdAfIupg=";
   };
 
-  cargoHash = "sha256-wWJIZRiDK32uGroIG36QvRSvPw18nFGfp7OI7VNhCWE=";
+  cargoHash = "sha256-F1dUv1SR6cf1o6a2JG2i2fCgjZpGsG20mskIrf3oiHY=";
 
   enableParallelBuilding = true;
 
@@ -32,12 +32,12 @@ rustPlatform.buildRustPackage {
   ];
 
   postPatch = ''
-    substituteInPlace src/daemon/hayabusa.service \
+    substituteInPlace distribution/hayabusa.service \
       --replace "/usr/local" "$out"
   '';
 
   postInstall = ''
-    install -Dm444 src/daemon/hayabusa.service -t $out/lib/systemd/system/
+    install -Dm444 distribution/hayabusa.service -t $out/lib/systemd/system/
   '';
 
   meta = {
