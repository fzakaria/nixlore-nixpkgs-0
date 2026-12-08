From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.FeNEU: fix build
Date: Tue, 08 Dec 2026 10:36:13 +0000
Message-ID: <599160.patch.f5d41cc93e25@nixpkgs.nixlore.dev>
In-Reply-To: <599160@nixpkgs.nixlore.dev>
References: <599160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599160/commits/f5d41cc93e253a8ec9ced47f37c55f010cf1bb56
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..07af81cc866e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -486,6 +486,7 @@ let
     ChemmineOB = [ pkgs.pkg-config ];
     CytoML = [ pkgs.libxml2 ]; # for xml2-config
     DirichletMultinomial = [ pkgs.gsl ]; # for gsl-config
+    FeNEU = [ pkgs.glibcLocales ];
     GLAD = [ pkgs.gsl ]; # for gsl-config
     GPBayes = [ pkgs.gsl ]; # for gsl-config
     ICESat2VegR = with pkgs; [
@@ -2291,6 +2292,12 @@ let
       };
     });
 
+    FeNEU = old.FeNEU.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        LC_ALL = "en_US.UTF-8";
+      };
+    });
+
     FlexReg = old.FlexReg.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
