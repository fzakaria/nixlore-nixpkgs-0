From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] kops_1_31: remove
Date: Sat, 17 Oct 2026 17:06:18 +0000
Message-ID: <575334.patch.dc5d48209518@nixpkgs.nixlore.dev>
In-Reply-To: <575334@nixpkgs.nixlore.dev>
References: <575334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575334/commits/dc5d482095189f938dc495df5f0d123a864d1f3c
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
index 4bf160497c63..ae80c6aee282 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -7,12 +7,6 @@ in
 {
   inherit mkKops;
 
-  kops_1_31 = mkKops (finalAttrs: {
-    version = "1.31.0";
-    sha256 = "sha256-q9megrNXXKJ/YqP/fjPHh8Oji4dPK5M3HLHa+ufwRAM=";
-    rev = "v${finalAttrs.version}";
-  });
-
   kops_1_32 = mkKops (finalAttrs: {
     version = "1.32.1";
     sha256 = "sha256-nQKeTDajtUffPBhPrPuaJ+1XWgLDUltwDQDZHkylys4=";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f00fe51c3537..7f32aa99d2d2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1332,6 +1332,7 @@ mapAliases {
   kodiPlain = throw "'kodiPlain' has been renamed to/replaced by 'kodi'"; # Converted to throw 2025-10-27
   kodiPlainWayland = throw "'kodiPlainWayland' has been renamed to/replaced by 'kodi-wayland'"; # Converted to throw 2025-10-27
   kodiPlugins = throw "'kodiPlugins' has been renamed to/replaced by 'kodiPackages'"; # Converted to throw 2025-10-27
+  kops_1_31 = throw "'kops_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-17
   krb5Full = throw "'krb5Full' has been renamed to/replaced by 'krb5'"; # Converted to throw 2025-10-27
   krunner-pass = throw "'krunner-pass' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84dd9710b7dc..4c146badb99e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10258,7 +10258,6 @@ with pkgs;
   # Exceptions are versions that we need to keep to allow upgrades from older NixOS releases
   inherit (callPackage ../applications/networking/cluster/kops { })
     mkKops
-    kops_1_31
     kops_1_32
     kops_1_33
     kops_1_34
