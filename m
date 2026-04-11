From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z88dk: disable fortify to fix buffer overflow in z80asm
Date: Sat, 11 Apr 2026 23:13:36 +0000
Message-ID: <509123.patch.7bec3ba0c9e9@nixpkgs.nixlore.dev>
In-Reply-To: <509123@nixpkgs.nixlore.dev>
References: <509123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509123/commits/7bec3ba0c9e978196870430014cc97d55fbd9f2f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z8/z88dk/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/z8/z88dk/package.nix b/pkgs/by-name/z8/z88dk/package.nix
index 9f987a04ce21..4699bf91b1a4 100644
--- a/pkgs/by-name/z8/z88dk/package.nix
+++ b/pkgs/by-name/z8/z88dk/package.nix
@@ -136,6 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
     rm src/z80asm/t/z80asm_lib.t
   '';
 
+  # z88dk-z80asm triggers buffer overflow detection with FORTIFY_SOURCE=3.
+  # Upstream bug: https://github.com/z88dk/z88dk/issues/3042
+  hardeningDisable = [ "fortify" ];
+
   # Parallel building is not working yet with the upstream Makefiles.
   # Explicitly switch this off for now.
   enableParallelBuilding = false;
