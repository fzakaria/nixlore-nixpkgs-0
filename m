From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ioquake3: add test
Date: Tue, 04 Aug 2026 06:59:49 +0000
Message-ID: <549043.patch.4db2faf5aa59@nixpkgs.nixlore.dev>
In-Reply-To: <549043@nixpkgs.nixlore.dev>
References: <549043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549043/commits/4db2faf5aa59db1f9a188b57f456fc5740992d40
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioquake3/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 44aac924ac43..3cf126a4414f 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -20,6 +20,7 @@
   unstableGitUpdater,
   bc,
   cmake,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -95,7 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru = {
+    inherit (nixosTests) ioquake3;
+    updateScript = unstableGitUpdater { };
+  };
 
   meta = {
     homepage = "https://ioquake3.org/";
