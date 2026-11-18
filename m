From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] versitygw: fix broken tests
Date: Wed, 18 Nov 2026 14:19:54 +0000
Message-ID: <589932.patch.4abfee9ee344@nixpkgs.nixlore.dev>
In-Reply-To: <589932@nixpkgs.nixlore.dev>
References: <589932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589932/commits/4abfee9ee344fa2484915c96716461ea0f238490
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versitygw/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index 8f3726d80e48..f34f2398d6af 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -45,6 +45,9 @@ buildGoModule (finalAttrs: {
         # requires real s3
         "^TestIntegration$"
 
+        # filesystem dependent
+        "^TestFallocSkipsCachedBucket$"
+
         # requires extended attributes
         "^TestObjectPublishLockHonorsContextWhileWaiting$"
         "^TestFsyncPutObject"
@@ -65,6 +68,8 @@ buildGoModule (finalAttrs: {
         "^TestFileToObjSkipsEntryWhoseInfoIsGone$"
         "^TestLiveObjVersionIdObjectRemoved$"
         "^TestHeadObjectDeleteMarker$"
+
+        # any skips after this will be ignored
         "/xattr$"
       ];
     in
