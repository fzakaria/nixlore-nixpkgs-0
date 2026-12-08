From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.doubletrs: fix build
Date: Tue, 08 Dec 2026 10:38:33 +0000
Message-ID: <599168.patch.ea1b2decab2d@nixpkgs.nixlore.dev>
In-Reply-To: <599168@nixpkgs.nixlore.dev>
References: <599168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599168/commits/ea1b2decab2d0ac368d9246714c653cde5555841
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..58babec56b76 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -701,6 +701,10 @@ let
     ];
     diseq = [ pkgs.gsl ]; # for gsl-config
     diversitree = [ pkgs.gsl ]; # for gsl-config
+    doubletrs = with pkgs; [
+      cargo
+      rustc
+    ];
     drogonR = [ pkgs.pkg-config ];
     dwg2geo = with pkgs; [
       cargo
