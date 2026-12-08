From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.sundialr: fix build
Date: Tue, 08 Dec 2026 10:35:45 +0000
Message-ID: <599159.patch.ae3e41d0037a@nixpkgs.nixlore.dev>
In-Reply-To: <599159@nixpkgs.nixlore.dev>
References: <599159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599159/commits/ae3e41d0037a7d50ac085b11f84659494c9fce25
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..f60ab675c79b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1068,7 +1068,11 @@ let
     string2path = [ pkgs.cargo ];
     stringfish = [ pkgs.pkg-config ];
     stringi = [ pkgs.pkg-config ];
-    sundialr = [ pkgs.cmake ];
+    sundialr = with pkgs; [
+      cmake
+      perl
+      which
+    ];
     survSNP = [ pkgs.gsl ]; # for gsl-config
     surveyvoi = [ pkgs.pkg-config ];
     symbolicQspray = [ pkgs.pkg-config ];
