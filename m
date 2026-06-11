From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] various: switch buildRustPackage packages to use finalAttrs
Date: Thu, 11 Jun 2026 09:25:15 +0000
Message-ID: <530666.patch.22e153b4b004@nixpkgs.nixlore.dev>
In-Reply-To: <530666@nixpkgs.nixlore.dev>
References: <530666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530666/commits/22e153b4b004355a3634ad773115c42f5658eeb1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit applies d26a1a9e5e2a286f8a16f1abfbaf184e577febe3
for only the kdash package.

This was done manually since cherry-pick did not work without conflicts.

Not-cherry-picked-because: Conflicts. Done manually for this package
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/kd/kdash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kd/kdash/package.nix b/pkgs/by-name/kd/kdash/package.nix
index ad2de8193f0b..f9cc5f64fa11 100644
--- a/pkgs/by-name/kd/kdash/package.nix
+++ b/pkgs/by-name/kd/kdash/package.nix
@@ -9,14 +9,14 @@
   libxcb-util,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kdash";
   version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "kdash-rs";
     repo = "kdash";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-fFpdWVoeWycnp/hRw2S+hYpnXYmCs+rLqcZdmSSMGwI=";
   };
 
@@ -43,4 +43,4 @@ rustPlatform.buildRustPackage rec {
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ matthiasbeyer ];
   };
-}
+})
