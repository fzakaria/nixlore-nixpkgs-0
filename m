From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bsc: set updateScript
Date: Sat, 11 Oct 2025 17:24:41 +0000
Message-ID: <451066.patch.ba9e09cc7687@nixpkgs.nixlore.dev>
In-Reply-To: <451066@nixpkgs.nixlore.dev>
References: <451066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451066/commits/ba9e09cc7687acec60caf56538faae54f4a5f960
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bs/bsc/package.nix b/pkgs/by-name/bs/bsc/package.nix
index 274e258dba34..e9993023f300 100644
--- a/pkgs/by-name/bs/bsc/package.nix
+++ b/pkgs/by-name/bs/bsc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   llvmPackages,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=${placeholder "out"}"
   ];
 
+  passthru.updateScript = nix-update-script {};
+
   meta = {
     description = "High performance block-sorting data compression library";
     homepage = "http://libbsc.com/";
