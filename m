From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rPackages.SQLformatteR: fix build
Date: Mon, 03 Nov 2025 22:25:18 +0000
Message-ID: <458269.patch.e0aff42d7c80@nixpkgs.nixlore.dev>
In-Reply-To: <458269@nixpkgs.nixlore.dev>
References: <458269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458269/commits/e0aff42d7c801591954a14b22625c9a072fefa90
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index dd8345c41677..21b0c235fc08 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -859,6 +859,10 @@ let
       cargo
       rustc
     ];
+    SQLFormatteR = with pkgs; [
+      cargo
+      rustc
+    ];
     strawr = with pkgs; [ curl.dev ];
     string2path = [ pkgs.cargo ];
     terra = with pkgs; [
@@ -1979,6 +1983,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    SQLFormatteR = old.SQLFormatteR.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     tok = old.tok.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
