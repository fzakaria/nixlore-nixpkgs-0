From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.openafs: Patch for Linux kernel 7.2
Date: Wed, 19 Aug 2026 22:30:02 +0000
Message-ID: <554500.patch.68ee6a3da2fa@nixpkgs.nixlore.dev>
In-Reply-To: <554500@nixpkgs.nixlore.dev>
References: <554500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554500/commits/68ee6a3da2fac453a06e5e44d52d6539dfed7599
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 62001c79f8df1d64866eea6caab35c3ead33b7a4)
---
 pkgs/by-name/op/openafs/module.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 234498b7b3dc..1873acf72e99 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -28,6 +28,18 @@ stdenv.mkDerivation {
   inherit src;
 
   patches = [
+    # LINUX: Disable osi_dnlc
+    (fetchpatch {
+      url = "https://gerrit.openafs.org/changes/16927/revisions/a3bd427be8437a38c96ac34ef8216e58ab999945/patch";
+      hash = "sha256-q0AOGpWL1r2hMLQgowMBkfOcEvhXEhXVLe1A/tlawFo=";
+      decode = "base64 -d";
+    })
+    # linux: replace strncpy with strscpy
+    (fetchpatch {
+      url = "https://gerrit.openafs.org/changes/16928/revisions/5f04ae748a1ede14882174a81dfa38baa2e66a20/patch";
+      hash = "sha256-fwzRzS799Y68l29vlzIAmHLda57gToLippgNMKWfWaw=";
+      decode = "base64 -d";
+    })
   ];
 
   nativeBuildInputs = [
