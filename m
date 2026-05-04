From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] darwin.adv_cmds: restore mklocale and colldef
Date: Mon, 04 May 2026 09:23:02 +0000
Message-ID: <516396.patch.999ae132ea99@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/999ae132ea995cb0881c479b0f77aa8a15a06d14
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are needed to build the old locale data we have.
---
 .../darwin/by-name/ad/adv_cmds/package.nix         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
index 08ba03f237b2..3ded625c156b 100644
--- a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   bison,
+  fetchpatch2,
   flex,
   libxo,
   mkAppleDerivation,
@@ -38,6 +39,19 @@ mkAppleDerivation {
     "man"
   ];
 
+  patches = [
+    # We need `colldef` and `mklocale` due to building old locale data. Revert their removal.
+    (fetchpatch2 {
+      url = "https://github.com/apple-oss-distributions/adv_cmds/commit/6bed8737a34dbb54782a18f47dccf933a9967a12.patch?full_index=1";
+      includes = [
+        "colldef/*"
+        "mklocale/*"
+      ];
+      revert = true;
+      hash = "sha256-zDXYuYRak9t9ZnAacl3h5i36g7Law/fLdTKf+YDeRUk=";
+    })
+  ];
+
   xcodeHash = "sha256-L27TYv2zdKx0WKTBgHSv9Q0FCwrW4o83EmtDyqFM1fs=";
 
   postPatch = ''
