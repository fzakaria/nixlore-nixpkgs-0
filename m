From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu{-primehack}: add update regex to the variants
Date: Wed, 25 Nov 2026 11:58:50 +0000
Message-ID: <593017.patch.c351359d0d48@nixpkgs.nixlore.dev>
In-Reply-To: <593017@nixpkgs.nixlore.dev>
References: <593017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593017/commits/c351359d0d48272ec829b88ef00f1c30f0730ba9
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index acff57856602..08cdf9742135 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -62,6 +62,10 @@ let
     "normal" = finalAttrs: {
       pname = "dolphin-emu";
       version = "2609b"; # Please backport to stable for netplay compat
+      updateScriptArgs = [
+        "--version-regex"
+        "^([0-9]{4}[a-z]*)$"
+      ];
 
       src = fetchFromGitHub {
         owner = "dolphin-emu";
@@ -291,12 +295,11 @@ stdenv.mkDerivation (
         };
 
       };
-      updateScript = nix-update-script {
-        extraArgs = [
-          "--version-regex"
-          "([0-9]+[a-z]*)"
-        ];
-      };
+      updateScript = nix-update-script (
+        lib.optionalAttrs (variantInfo ? updateScriptArgs) {
+          extraArgs = variantInfo.updateScriptArgs;
+        }
+      );
     };
   }
 )
