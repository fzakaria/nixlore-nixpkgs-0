From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.awdb: add missing dep
Date: Wed, 05 Nov 2025 21:44:03 +0000
Message-ID: <458954.patch.9e132d3b5bdd@nixpkgs.nixlore.dev>
In-Reply-To: <458954@nixpkgs.nixlore.dev>
References: <458954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458954/commits/9e132d3b5bdd3419571e9474d22f19c542f11b69
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another one bites the rustc
---
 pkgs/development/r-modules/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4df2ec6c11d9..4d46bd3e5caf 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -873,7 +873,10 @@ let
       cargo
       rustc
     ];
-    awdb = [ pkgs.cargo ];
+    awdb = with pkgs; [
+      cargo
+      rustc
+    ];
     apcf = with pkgs; [ geos ];
     SemiCompRisks = [ pkgs.gsl ];
     showtext = with pkgs; [
