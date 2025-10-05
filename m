From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchNextcloudApp: add pkgs.test
Date: Sun, 05 Oct 2025 13:58:53 +0000
Message-ID: <448860.patch.a05535db0d4c@nixpkgs.nixlore.dev>
In-Reply-To: <448860@nixpkgs.nixlore.dev>
References: <448860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448860/commits/a05535db0d4cc640e22f1dfc0105ddc51c59ce80
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e27f6eba7c2cad16ad5f10dae220830abb68321a)
---
 pkgs/build-support/fetchnextcloudapp/default.nix | 1 -
 pkgs/test/default.nix                            | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index 79f2edeae109..ab145892e3ab 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -48,7 +48,6 @@ applyPatches (
         exit 1
       fi
     '';
-    # Optionally set name if appName and appVersion are provided
   }
   // lib.optionalAttrs (appName != null && appVersion != null) {
     name = "nextcloud-app-${appName}-${appVersion}";
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index cb84a3af26a0..96d51b92718d 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -127,6 +127,7 @@ with pkgs;
   fetchDebianPatch = callPackages ../build-support/fetchdebianpatch/tests.nix { };
   fetchzip = callPackages ../build-support/fetchzip/tests.nix { };
   fetchgit = callPackages ../build-support/fetchgit/tests.nix { };
+  fetchNextcloudApp = callPackages ../build-support/fetchnextcloudapp/tests.nix { };
   fetchFirefoxAddon = callPackages ../build-support/fetchfirefoxaddon/tests.nix { };
   fetchPypiLegacy = callPackages ../build-support/fetchpypilegacy/tests.nix { };
 
