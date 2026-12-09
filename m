From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vfox: 1.1.0 -> 1.1.1
Date: Wed, 09 Dec 2026 06:27:37 +0000
Message-ID: <599706.patch.cc6c47083810@nixpkgs.nixlore.dev>
In-Reply-To: <599706@nixpkgs.nixlore.dev>
References: <599706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599706/commits/cc6c47083810d139bf67834b0ded0bc838cd397b
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vf/vfox/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vf/vfox/package.nix b/pkgs/by-name/vf/vfox/package.nix
index 1b43b200a9e1..3586e254f356 100644
--- a/pkgs/by-name/vf/vfox/package.nix
+++ b/pkgs/by-name/vf/vfox/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vfox";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "version-fox";
     repo = "vfox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j7MprO2ko3dLbWrgEbaiVnpKBP5fjEBZD5uD30mFPCc=";
+    hash = "sha256-iymqWnlL0AF3k6F0sgQmkemJVBeuVG2lHjGpBB2zpKQ=";
   };
 
-  vendorHash = "sha256-494nqL6KiUk4VeKlG9YHFpgACgaYC3SR1I1EViD71Jw=";
+  vendorHash = "sha256-NjvIGzdpPVSlLkUVebB8bh1IFbyImnJ1KcAtiIxZWFQ=";
 
   __darwinAllowLocalNetworking = true;
 
@@ -36,6 +36,13 @@ buildGoModule (finalAttrs: {
         "TestGetRequest"
         "TestHeadRequest"
         "TestDownloadFile"
+        # chmod with setgid/setuid bits is not permitted in the sandbox
+        "TestMigrateCrossDevicePreservesSpecialDirModeBits"
+        "TestMigrateCrossDevicePreservesOwnerAndDropsSetuidOnChownFailure"
+        "TestMigrateCreatedDestRootPreservesOwnerGroupAndMode"
+        "TestMigrateResumedCreatedDestAppliesOldRootSettingsAtFinish"
+        "TestMigrateCrossDeviceKeepsDestAndCopiedDirsOwnerOnlyWhileCopying"
+        "TestMigrateResumedCreatedDestAppliesModeAndACLAfterFailedRerun"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
