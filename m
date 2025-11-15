From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] prefer-remote-fetch: preserve callable attributes
Date: Sat, 15 Nov 2025 20:12:28 +0000
Message-ID: <462034.patch.98d1fcd0588f@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034/commits/98d1fcd0588f318d4e98051da58148a51bf3808b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/prefer-remote-fetch/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/prefer-remote-fetch/default.nix b/pkgs/build-support/prefer-remote-fetch/default.nix
index c39caf4d6b4d..47f724f57f0b 100644
--- a/pkgs/build-support/prefer-remote-fetch/default.nix
+++ b/pkgs/build-support/prefer-remote-fetch/default.nix
@@ -14,7 +14,8 @@ self: super:
 let
   preferLocal =
     orig:
-    self.lib.extendMkDerivation {
+    (if self.lib.isAttrs orig then orig else { })
+    // self.lib.extendMkDerivation {
       constructDrv = orig;
       extendDrvArgs =
         finalAttrs:
@@ -33,9 +34,7 @@ in
   buildenv = preferLocal super.buildenv;
   fetchfossil = preferLocal super.fetchfossil;
   fetchdocker = preferLocal super.fetchdocker;
-  fetchgit = (preferLocal super.fetchgit) // {
-    inherit (super.fetchgit) getRevWithTag;
-  };
+  fetchgit = (preferLocal super.fetchgit);
   fetchgx = preferLocal super.fetchgx;
   fetchhg = preferLocal super.fetchhg;
   fetchipfs = preferLocal super.fetchipfs;
