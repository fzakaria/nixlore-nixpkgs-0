From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] rPackages.bigPLSR: fix build
Date: Thu, 19 Feb 2026 22:54:35 +0000
Message-ID: <492288.patch.a8cd335f26eb@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/a8cd335f26ebfd4c41044b85b0a080c4312be9b6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0d311c5ac7c8..2546967bc243 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3169,6 +3169,10 @@ let
       preConfigure = "patchShebangs configure";
     });
 
+    bigPLSR = old.bigPLSR.overrideAttrs (_: {
+      preConfigure = "patchShebangs configure";
+    });
+
     RPesto = old.RPesto.overrideAttrs (_: {
       preConfigure = "patchShebangs configure";
     });
