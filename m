From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] kops_1_32: remove
Date: Sat, 17 Oct 2026 17:06:19 +0000
Message-ID: <575334.patch.39b344e9a47c@nixpkgs.nixlore.dev>
In-Reply-To: <575334@nixpkgs.nixlore.dev>
References: <575334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575334/commits/39b344e9a47c5fe6a291ba7d6a6e45e2b2b56970
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outside the last three supported Kubernetes versions.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/applications/networking/cluster/kops/default.nix | 6 ------
 pkgs/top-level/aliases.nix                            | 1 +
 pkgs/top-level/all-packages.nix                       | 1 -
 3 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index ae80c6aee282..20613f37f1cf 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -7,12 +7,6 @@ in
 {
   inherit mkKops;
 
-  kops_1_32 = mkKops (finalAttrs: {
-    version = "1.32.1";
-    sha256 = "sha256-nQKeTDajtUffPBhPrPuaJ+1XWgLDUltwDQDZHkylys4=";
-    rev = "v${finalAttrs.version}";
-  });
-
   kops_1_33 = mkKops (finalAttrs: {
     version = "1.33.0";
     sha256 = "sha256-VnnKWcU83yqsKW54Q1tr99/Ln8ppMyB7GLl70rUFGDY=";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7f32aa99d2d2..a95ed5f5aee1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1333,6 +1333,7 @@ mapAliases {
   kodiPlainWayland = throw "'kodiPlainWayland' has been renamed to/replaced by 'kodi-wayland'"; # Converted to throw 2025-10-27
   kodiPlugins = throw "'kodiPlugins' has been renamed to/replaced by 'kodiPackages'"; # Converted to throw 2025-10-27
   kops_1_31 = throw "'kops_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-17
+  kops_1_32 = throw "'kops_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-17
   krb5Full = throw "'krb5Full' has been renamed to/replaced by 'krb5'"; # Converted to throw 2025-10-27
   krunner-pass = throw "'krunner-pass' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c146badb99e..af984e7aad38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10258,7 +10258,6 @@ with pkgs;
   # Exceptions are versions that we need to keep to allow upgrades from older NixOS releases
   inherit (callPackage ../applications/networking/cluster/kops { })
     mkKops
-    kops_1_32
     kops_1_33
     kops_1_34
     kops_1_35
