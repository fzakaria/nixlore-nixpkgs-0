From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] prefer-remote-fetch: preserve callable attributes
Date: Sun, 16 Aug 2026 08:06:53 +0000
Message-ID: <553251.patch.88adab9feb91@nixpkgs.nixlore.dev>
In-Reply-To: <553251@nixpkgs.nixlore.dev>
References: <553251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553251/commits/88adab9feb917cb61c7f740d2241f7c9258349b2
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
