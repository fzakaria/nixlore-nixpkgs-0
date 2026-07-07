From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/47] rPackages.Rmpi: fix missing symbol error
Date: Tue, 07 Jul 2026 15:56:23 +0000
Message-ID: <539315.patch.f9effd33385f@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/f9effd33385ff2de5920f6d833ec902e91af591a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e09299c5a80d..f0af56ae58d4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -488,7 +488,10 @@ let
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
