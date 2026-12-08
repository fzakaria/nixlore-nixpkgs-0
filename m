From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.bnviewer: fix build
Date: Tue, 08 Dec 2026 10:37:48 +0000
Message-ID: <599164.patch.927675d47074@nixpkgs.nixlore.dev>
In-Reply-To: <599164@nixpkgs.nixlore.dev>
References: <599164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599164/commits/927675d470742bfcebe596a981e3a035054b7d4b
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..f9aa99cbfa6b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -651,6 +651,7 @@ let
     ];
     bioacoustics = [ pkgs.cmake ];
     blosc = [ pkgs.pkg-config ];
+    bnviewer = [ pkgs.glibcLocales ];
     cairoDevice = [ pkgs.pkg-config ];
     cartogramR = [ pkgs.pkg-config ];
     catSurv = [ pkgs.gsl ]; # for gsl-config via RcppGSL
@@ -2634,6 +2635,12 @@ let
       enableParallelBuilding = false;
     });
 
+    bnviewer = old.bnviewer.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        LC_ALL = "en_US.UTF-8";
+      };
+    });
+
     cbq = old.cbq.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
