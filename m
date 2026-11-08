From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bdt: use system zstd
Date: Sun, 08 Nov 2026 19:14:05 +0000
Message-ID: <585059.patch.5eef4fcf4d74@nixpkgs.nixlore.dev>
In-Reply-To: <585059@nixpkgs.nixlore.dev>
References: <585059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585059/commits/5eef4fcf4d74842018f8bf45ed58ff78142799ac
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bd/bdt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bd/bdt/package.nix b/pkgs/by-name/bd/bdt/package.nix
index 437bce935a0f..0c804f4c55af 100644
--- a/pkgs/by-name/bd/bdt/package.nix
+++ b/pkgs/by-name/bd/bdt/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  zstd,
 }:
 rustPlatform.buildRustPackage {
   pname = "bdt";
@@ -16,6 +18,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-TikWh0U56x3HKca5Dj68Z59mOgedv+K5r+y7/CcpWa8=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   meta = {
     description = "CLI tool to query parquet, json and avro files";
     homepage = "https://github.com/datafusion-contrib/bdt";
