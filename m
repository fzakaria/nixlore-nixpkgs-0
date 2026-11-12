From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lune: fix build with system aws-lc and zstd
Date: Thu, 12 Nov 2026 03:34:13 +0000
Message-ID: <587006.patch.9636d20cd8e7@nixpkgs.nixlore.dev>
In-Reply-To: <587006@nixpkgs.nixlore.dev>
References: <587006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587006/commits/9636d20cd8e76ca1921bc4427d4c7e723563c302
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lune/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lu/lune/package.nix b/pkgs/by-name/lu/lune/package.nix
index 906c891fe090..ab2b20bf40d3 100644
--- a/pkgs/by-name/lu/lune/package.nix
+++ b/pkgs/by-name/lu/lune/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
+  aws-lc,
+  zstd,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "lune";
@@ -19,6 +21,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-QnLpJK5ORrRySYEVQ+asRB2fXoPISMZ93pkN8NiZAfY=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''
     rm .cargo/config.toml
