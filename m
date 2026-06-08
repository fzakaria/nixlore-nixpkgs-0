From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] murmure: don't depend on cargoDeps internal directory naming
Date: Mon, 08 Jun 2026 00:19:54 +0000
Message-ID: <529334.patch.763584c28b63@nixpkgs.nixlore.dev>
In-Reply-To: <529334@nixpkgs.nixlore.dev>
References: <529334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529334/commits/763584c28b635944c8a83c63f4afdba3223fecc0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/murmure/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/murmure/package.nix b/pkgs/by-name/mu/murmure/package.nix
index f45f9f8ea825..900e2d806e2a 100644
--- a/pkgs/by-name/mu/murmure/package.nix
+++ b/pkgs/by-name/mu/murmure/package.nix
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # The libappindicator_sys crate loads these libraries at runtime
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace $cargoDepsCopy/source-registry-0/libappindicator-sys-*/src/lib.rs \
+    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
       --replace-fail \
         "libayatana-appindicator3.so.1" \
         "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1" \
