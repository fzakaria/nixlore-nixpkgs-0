From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/44] i3-ratiosplit: modernize derivation
Date: Wed, 18 Feb 2026 16:33:09 +0000
Message-ID: <491803.patch.5a69db0ba6f2@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/5a69db0ba6f2ecd7aadeec89aa1966580c94b418
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-ratiosplit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/i3/i3-ratiosplit/package.nix b/pkgs/by-name/i3/i3-ratiosplit/package.nix
index 8ff464a70ce3..f4b23b38eddb 100644
--- a/pkgs/by-name/i3/i3-ratiosplit/package.nix
+++ b/pkgs/by-name/i3/i3-ratiosplit/package.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "i3-ratiosplit";
   version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "333fred";
     repo = "i3-ratiosplit";
-    rev = "v${version}";
-    sha256 = "0yfmr5zk2c2il9d31yjjbr48sqgcq6hp4a99hl5mjm2ajyhy5bz3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-46/ioZdKVFkLhSkpcqHB7GGNSF5S+jBaolEwMX/J1Xk=";
   };
 
   cargoHash = "sha256-no5fJ5nlwyS/PVi9J5Ek3c3Rp7A3MflpReo9kwJrj6U=";
@@ -28,4 +28,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ svrana ];
     platforms = lib.platforms.linux;
   };
-}
+})
