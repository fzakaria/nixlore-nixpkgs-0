From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.blisa: fix build
Date: Tue, 08 Dec 2026 10:36:37 +0000
Message-ID: <599161.patch.494e56ec2ebb@nixpkgs.nixlore.dev>
In-Reply-To: <599161@nixpkgs.nixlore.dev>
References: <599161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599161/commits/494e56ec2ebb13d0a2f1da9a20d33f25f19b35de
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..6339024a1fec 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -650,6 +650,7 @@ let
       which
     ];
     bioacoustics = [ pkgs.cmake ];
+    blisa = [ pkgs.glibcLocales ];
     blosc = [ pkgs.pkg-config ];
     cairoDevice = [ pkgs.pkg-config ];
     cartogramR = [ pkgs.pkg-config ];
@@ -2634,6 +2635,12 @@ let
       enableParallelBuilding = false;
     });
 
+    blisa = old.blisa.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        LC_ALL = "en_US.UTF-8";
+      };
+    });
+
     cbq = old.cbq.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
