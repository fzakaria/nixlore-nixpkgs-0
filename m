From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security-wrappers: extract unsecvars.h without glibc build inputs
Date: Sat, 28 Nov 2026 14:54:35 +0000
Message-ID: <594594.patch.718947a416d0@nixpkgs.nixlore.dev>
In-Reply-To: <594594@nixpkgs.nixlore.dev>
References: <594594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594594/commits/718947a416d00afd42d435c9089c74c77915a0ca
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 23 ++++++++++++---------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 7d1c24674d09..c7c47489711b 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -29,16 +29,19 @@ let
       # They're taken from pkgs.glibc so that we don't have to keep as close
       # an eye on glibc changes. Not every relevant variable is in this header,
       # so we maintain a slightly stricter list in wrapper.c itself as well.
-      unsecvars = lib.overrideDerivation (pkgs.srcOnly pkgs.glibc) (
-        { name, ... }:
-        {
-          name = "${name}-unsecvars";
-          installPhase = ''
-            mkdir $out
-            cp sysdeps/generic/unsecvars.h $out
-          '';
-        }
-      );
+      unsecvars = pkgs.buildPackages.stdenvNoCC.mkDerivation {
+        name = "${pkgs.glibc.pname}-${pkgs.glibc.version}-unsecvars";
+        inherit (pkgs.glibc) src patches;
+        phases = [
+          "unpackPhase"
+          "patchPhase"
+          "installPhase"
+        ];
+        installPhase = ''
+          mkdir $out
+          cp sysdeps/generic/unsecvars.h $out
+        '';
+      };
     };
 
   fileModeType =
