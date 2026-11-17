From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maturin: use cargoDeps instead of cargoHash
Date: Tue, 17 Nov 2026 02:55:50 +0000
Message-ID: <589291.patch.8505a907da6c@nixpkgs.nixlore.dev>
In-Reply-To: <589291@nixpkgs.nixlore.dev>
References: <589291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589291/commits/8505a907da6c08b14156bbcb3ddfab00390a102c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prep for Python packaging.
---
 pkgs/by-name/ma/maturin/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index e15e6fa3f35f..7bc45ad0a86a 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -22,7 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Bqqq+oVivqrpbEXoWRwMQ6slefnPcEGSnLRXy5SIyys=";
   };
 
-  cargoHash = "sha256-Ch2FOMk7KkZrb+iqJeUI0NfHltEI2sXpGkT0m6jnbp0=";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Ch2FOMk7KkZrb+iqJeUI0NfHltEI2sXpGkT0m6jnbp0=";
+  };
 
   nativeBuildInputs = [
     pkg-config
