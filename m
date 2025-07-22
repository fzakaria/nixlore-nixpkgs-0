From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snphost: 0.6.0 -> 0.6.1
Date: Tue, 22 Jul 2025 11:23:14 +0000
Message-ID: <427424.patch.eba6abdc9414@nixpkgs.nixlore.dev>
In-Reply-To: <427424@nixpkgs.nixlore.dev>
References: <427424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427424/commits/eba6abdc941415e08ec0e2a92b87294290583192
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/virtee/snphost/releases/tag/v0.6.1

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/sn/snphost/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snphost/package.nix b/pkgs/by-name/sn/snphost/package.nix
index 3b1bc4674345..092ca8b83c16 100644
--- a/pkgs/by-name/sn/snphost/package.nix
+++ b/pkgs/by-name/sn/snphost/package.nix
@@ -14,17 +14,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "snphost";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "virtee";
     repo = "snphost";
     tag = "v${version}";
-    hash = "sha256-sBEIQQ0vfwQh5eqsC6x37VDlbXuBUybRh4LNUjfEJ5A=";
+    hash = "sha256-FvHawwoIqCiZ+Jm1itDWspaI+vDN6xDfeI11KoiO/DU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-aNXv6Av3JvnTqTbxX70FmwEF4jJaQmD6FHjvh7om9iE=";
+  cargoHash = "sha256-ZOXOfFYingTBq5LfJqHRf6ZdvrdY1Zve/ZMnAE25kPM=";
 
   nativeBuildInputs = [
     asciidoctor
@@ -39,6 +39,8 @@ rustPlatform.buildRustPackage rec {
     zlib
   ];
 
+  env.OPENSSL_NO_VENDOR = true;
+
   # man page is placed in cargo's $OUT_DIR, which is randomized.
   # Contacted upstream about it, for now use find to locate it.
   postInstall = ''
