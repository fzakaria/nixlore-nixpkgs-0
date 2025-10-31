From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/82] rPackages.rbm25: fix build
Date: Fri, 31 Oct 2025 23:06:18 +0000
Message-ID: <457385.patch.33b22315cb2c@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/33b22315cb2c03728c528d1d5889353d326d2db7
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c0c443f4fcc2..2e93880f32cf 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -697,6 +697,10 @@ let
     RAppArmor = [ pkgs.libapparmor ];
     rapportools = [ pkgs.which ];
     rapport = [ pkgs.which ];
+    rbm25 = with pkgs; [
+      cargo
+      rustc
+    ];
     rcdd = [ pkgs.gmp.dev ];
     RcppCNPy = [ pkgs.zlib.dev ];
     RcppGSL = [ pkgs.gsl ];
@@ -1963,6 +1967,10 @@ let
       '';
     });
 
+    rbm25 = old.rbm25.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     tok = old.tok.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
