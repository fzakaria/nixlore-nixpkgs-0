From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rPackages.Rmpi: fix missing symbol error
Date: Wed, 15 Jul 2026 20:44:49 +0000
Message-ID: <542356.patch.57b3cc6c634b@nixpkgs.nixlore.dev>
In-Reply-To: <542356@nixpkgs.nixlore.dev>
References: <542356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542356/commits/57b3cc6c634b063cbae6d226ab6803285f7673dc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d8393cdcf898..78cb4ebc1502 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -486,7 +486,10 @@ let
     Rigraphlib = [ pkgs.cmake ];
     Rlibeemd = [ pkgs.gsl ]; # for gsl-config
     RmecabKo = [ pkgs.mecab ]; # for mecab-config
-    Rmpi = [ pkgs.prrte ];
+    Rmpi = with pkgs; [
+      pkg-config
+      prrte
+    ];
     RoBMA = [ pkgs.pkg-config ];
     RoBSA = [ pkgs.pkg-config ];
     Rpoppler = [ pkgs.pkg-config ];
