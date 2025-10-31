From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/82] rPackages.tomledit: fix build
Date: Fri, 31 Oct 2025 23:05:51 +0000
Message-ID: <457385.patch.78a98af71127@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/78a98af7112764458446a0d9157c0ad8afeef04a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e9f7fd443a7b..78ce5965261f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -758,6 +758,10 @@ let
     Rssa = [ pkgs.fftw.dev ];
     rsvg = [ pkgs.pkg-config ];
     runjags = [ pkgs.jags ];
+    tomledit = with pkgs; [
+      cargo
+      rustc
+    ];
     xslt = [ pkgs.pkg-config ];
     RVowpalWabbit = with pkgs; [
       zlib.dev
@@ -1797,6 +1801,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    tomledit = old.tomledit.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     ymd = old.ymd.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
