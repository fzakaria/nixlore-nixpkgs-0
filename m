From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/plymouth: list available themes if the current one does not exist
Date: Fri, 29 Aug 2025 23:03:11 +0000
Message-ID: <438418.patch.c7c502a5fc71@nixpkgs.nixlore.dev>
In-Reply-To: <438418@nixpkgs.nixlore.dev>
References: <438418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438418/commits/c7c502a5fc719dda78f07678aa49139dc4870b0f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/plymouth.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 84ff3e4af48e..270f562459c9 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -192,6 +192,7 @@ in
           # Check if the actual requested theme is here
           if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
               echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
+              echo "The following themes exist: $(ls ${themesEnv}/share/plymouth/themes/)"
               exit 1
           fi
 
@@ -208,6 +209,7 @@ in
           # Check if the actual requested theme is here
           if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
               echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
+              echo "The following themes exist: $(ls ${themesEnv}/share/plymouth/themes/)"
               exit 1
           fi
 
@@ -290,6 +292,7 @@ in
       # Check if the actual requested theme is here
       if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
           echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
+          echo "The following themes exist: $(ls ${themesEnv}/share/plymouth/themes/)"
           exit 1
       fi
 
