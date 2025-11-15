From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.packagefinder: fix build
Date: Sat, 15 Nov 2025 11:04:39 +0000
Message-ID: <461882.patch.035e9f70070e@nixpkgs.nixlore.dev>
In-Reply-To: <461882@nixpkgs.nixlore.dev>
References: <461882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461882/commits/035e9f70070e5e3c34d60bea54cd7726e3bcbc27
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what type is `pf`, but it's not a data.frame. Possibly a
function? But we just have to ensure that it's a data.frame, and it's
all fine, it seems.
---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f0152970898e..dc41a1660d22 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2273,6 +2273,13 @@ let
       };
     });
 
+    packagefinder = old.packagefinder.overrideAttrs (attrs: {
+      postPatch = ''
+        substituteInPlace "R/packagefinder.r" --replace-fail \
+          "if(!is.null(pf)) {" "if(is.data.frame(pf)) {"
+      '';
+    });
+
     rawrr = old.rawrr.overrideAttrs (attrs: {
       postPatch = ''
         substituteInPlace "R/zzz.R" "R/dotNetAssembly.R" --replace-warn \
