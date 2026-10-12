From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-web: backport item details XSS fix
Date: Mon, 12 Oct 2026 00:46:11 +0000
Message-ID: <573032.patch.5719d6d0746d@nixpkgs.nixlore.dev>
In-Reply-To: <573032@nixpkgs.nixlore.dev>
References: <573032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573032/commits/5719d6d0746debcb0b2cb4f7b70b82c5f776ba9c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master is on 12.2 that includes the fix.
---
 pkgs/by-name/je/jellyfin-web/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
index 29f64fc61ab8..4e3b475e4b62 100644
--- a/pkgs/by-name/je/jellyfin-web/package.nix
+++ b/pkgs/by-name/je/jellyfin-web/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   buildNpmPackage,
   nodejs_22,
   nix-update-script,
@@ -26,6 +27,18 @@ buildNpmPackage (finalAttrs: {
 
   nodejs = nodejs_22;
 
+  patches = [
+    # Escape track titles and external URLs on the item details page.
+    # https://github.com/jellyfin/jellyfin-web/pull/8533
+    (fetchpatch {
+      url = "https://github.com/jellyfin/jellyfin-web/commit/4cffcb7d34d3707caaad68d5a0acad0c39287971.patch";
+      # src/apps/legacy/ -> src/
+      stripLen = 4;
+      extraPrefix = "src/";
+      hash = "sha256-tLZVsnKNFznKLM7K0R2oJzZeBun3g47Fbjqp0NNtx9E=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace webpack.common.js \
       --replace-fail "git describe --always --dirty" "echo ${finalAttrs.src.rev}"
