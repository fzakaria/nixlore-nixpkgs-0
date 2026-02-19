From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] rPackages.caugi: fix build
Date: Thu, 19 Feb 2026 22:54:18 +0000
Message-ID: <492288.patch.4bf605a455e7@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/4bf605a455e72c8d56e306a2712323c3da2784c5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 24d38d6599f0..252fb06276c4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -839,6 +839,10 @@ let
       cargo
       rustc
     ];
+    caugi = with pkgs; [
+      cargo
+      rustc
+    ];
     sdcTable = with pkgs; [
       gmp
       glpk
@@ -1915,6 +1919,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    caugi = old.caugi.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     enderecobr = old.enderecobr.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
       nativeBuildInputs = attrs.nativeBuildInputs ++ [
