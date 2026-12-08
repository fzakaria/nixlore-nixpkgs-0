From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.statuser: fix build
Date: Tue, 08 Dec 2026 10:37:25 +0000
Message-ID: <599163.patch.ffa47ab9bc3e@nixpkgs.nixlore.dev>
In-Reply-To: <599163@nixpkgs.nixlore.dev>
References: <599163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599163/commits/ffa47ab9bc3ea71c0cc2b0b7e848de9a52c582da
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..6ad42b139f6b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1064,6 +1064,7 @@ let
       cargo
       rustc
     ];
+    statuser = [ pkgs.glibcLocales ];
     stpphawkes = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     string2path = [ pkgs.cargo ];
     stringfish = [ pkgs.pkg-config ];
@@ -3130,6 +3131,12 @@ let
       '';
     });
 
+    statuser = old.statuser.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        LC_ALL = "en_US.UTF-8";
+      };
+    });
+
     symengine = old.symengine.overrideAttrs (_: {
       preConfigure = ''
         rm configure
