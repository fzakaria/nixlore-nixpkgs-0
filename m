From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.manifoldsR: fix build
Date: Tue, 08 Dec 2026 10:39:45 +0000
Message-ID: <599172.patch.e9aa246d1ba4@nixpkgs.nixlore.dev>
In-Reply-To: <599172@nixpkgs.nixlore.dev>
References: <599172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599172/commits/e9aa246d1ba48f665b0f71de07546b31606cbb06
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..5ee3cd57f653 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -876,6 +876,10 @@ let
       geos # for geos-config
     ];
     magick = [ pkgs.pkg-config ];
+    manifoldsR = with pkgs; [
+      cargo
+      rustc
+    ];
     marcxmlr = [ pkgs.pkg-config ];
     markets = [ pkgs.gsl ]; # for gsl-config
     mashr = [ pkgs.gsl ]; # for gsl-config via RcppGSL
