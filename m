From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.harbinger: fix build
Date: Sun, 15 Feb 2026 20:25:57 +0000
Message-ID: <490817.patch.449f74f86290@nixpkgs.nixlore.dev>
In-Reply-To: <490817@nixpkgs.nixlore.dev>
References: <490817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490817/commits/449f74f862900558ac2ef5222538d9847b987441
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locale needs to be set to UTF-8 in order to build. Shouldn't this be the
default anyway?
---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 928a6fda8aca..2e799e3620b6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -568,6 +568,7 @@ let
       cargo
       rustc
     ];
+    harbinger = [ pkgs.glibcLocales ];
     haven = with pkgs; [ zlib.dev ];
     hellorust = [ pkgs.cargo ];
     hgwrr = [ pkgs.gsl ];
@@ -2259,6 +2260,12 @@ let
       hardeningDisable = [ "format" ];
     });
 
+    harbinger = old.harbinger.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        LC_ALL =  "en_US.UTF-8";
+      };
+    });
+
     HilbertVis = old.HilbertVis.overrideAttrs (attrs: {
       hardeningDisable = [ "format" ];
     });
