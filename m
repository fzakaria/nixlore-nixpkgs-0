From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchNextcloudApp: add pkgs.test
Date: Fri, 22 Aug 2025 17:08:52 +0000
Message-ID: <435930.patch.e27f6eba7c2c@nixpkgs.nixlore.dev>
In-Reply-To: <435930@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930/commits/e27f6eba7c2cad16ad5f10dae220830abb68321a
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchnextcloudapp/default.nix | 1 -
 pkgs/test/default.nix                            | 3 +++
 2 files changed, 3 insertions(+), 1 deletion(-)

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
index 6314049ed0bc..dd1e30d09fa5 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -131,6 +131,9 @@ with pkgs;
   fetchDebianPatch = recurseIntoAttrs (callPackages ../build-support/fetchdebianpatch/tests.nix { });
   fetchzip = recurseIntoAttrs (callPackages ../build-support/fetchzip/tests.nix { });
   fetchgit = recurseIntoAttrs (callPackages ../build-support/fetchgit/tests.nix { });
+  fetchNextcloudApp = recurseIntoAttrs (
+    callPackages ../build-support/fetchnextcloudapp/tests.nix { }
+  );
   fetchFromBitbucket = recurseIntoAttrs (callPackages ../build-support/fetchbitbucket/tests.nix { });
   fetchFirefoxAddon = recurseIntoAttrs (
     callPackages ../build-support/fetchfirefoxaddon/tests.nix { }
