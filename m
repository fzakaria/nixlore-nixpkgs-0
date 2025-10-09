From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/isolate: fix type for uid/gid options
Date: Thu, 09 Oct 2025 10:02:55 +0000
Message-ID: <450233.patch.9c63d6c2a265@nixpkgs.nixlore.dev>
In-Reply-To: <450233@nixpkgs.nixlore.dev>
References: <450233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450233/commits/9c63d6c2a2655a63db9c88fdbedcce9b96a7d79d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/isolate.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/isolate.nix b/nixos/modules/security/isolate.nix
index 9f0060e305ac..88dde22b31cf 100644
--- a/nixos/modules/security/isolate.nix
+++ b/nixos/modules/security/isolate.nix
@@ -79,7 +79,7 @@ in
     };
 
     firstUid = mkOption {
-      type = types.numbers.between 1000 65533;
+      type = types.ints.between 1000 65533;
       default = 60000;
       description = ''
         Start of block of UIDs reserved for sandboxes.
@@ -87,7 +87,7 @@ in
     };
 
     firstGid = mkOption {
-      type = types.numbers.between 1000 65533;
+      type = types.ints.between 1000 65533;
       default = 60000;
       description = ''
         Start of block of GIDs reserved for sandboxes.
@@ -95,7 +95,7 @@ in
     };
 
     numBoxes = mkOption {
-      type = types.numbers.between 1000 65533;
+      type = types.ints.between 1000 65533;
       default = 1000;
       description = ''
         Number of UIDs and GIDs to reserve, starting from
