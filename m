From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.relm: fix build
Date: Tue, 08 Dec 2026 09:37:41 +0000
Message-ID: <599135.patch.77ec91d4c01d@nixpkgs.nixlore.dev>
In-Reply-To: <599135@nixpkgs.nixlore.dev>
References: <599135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599135/commits/77ec91d4c01d4b324fe58d032ea1d38f7a00336c
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..724cefa13bf4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -966,6 +966,12 @@ let
     ];
     rcontroll = [ pkgs.gsl ]; # for gsl-config
     redux = [ pkgs.pkg-config ];
+    relm = with pkgs; [
+      cargo
+      cmake
+      rustc
+      which
+    ];
     reprex = [ pkgs.which ];
     resultant = [ pkgs.pkg-config ];
     rgdal = [ pkgs.gdal ]; # for gdal-config
