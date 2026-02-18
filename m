From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/44] i3wsr: modernize derivation
Date: Wed, 18 Feb 2026 16:33:25 +0000
Message-ID: <491803.patch.b28fb6c5eb9b@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/b28fb6c5eb9bfeb0c40bb091db0ab5eac95eae1d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3wsr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/i3/i3wsr/package.nix b/pkgs/by-name/i3/i3wsr/package.nix
index 0a8dfd4949ce..8ecbbfc428f7 100644
--- a/pkgs/by-name/i3/i3wsr/package.nix
+++ b/pkgs/by-name/i3/i3wsr/package.nix
@@ -6,14 +6,14 @@
   python3,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "i3wsr";
   version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "roosta";
     repo = "i3wsr";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8cQM2M9XjS4FSSX1/WHqmTP842Ahd1XoaqOWSGSEE0s=";
   };
 
@@ -37,4 +37,4 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sebbadk ];
   };
-}
+})
