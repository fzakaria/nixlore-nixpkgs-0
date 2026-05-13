From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singular: fix aarch64-darwin build
Date: Wed, 13 May 2026 17:26:44 +0000
Message-ID: <519859.patch.b5612f660975@nixpkgs.nixlore.dev>
In-Reply-To: <519859@nixpkgs.nixlore.dev>
References: <519859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519859/commits/b5612f66097582fcb1efef0111284cc6dec1811a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/singular/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/singular/package.nix b/pkgs/by-name/si/singular/package.nix
index 916a48e81297..6c5afc5b4f00 100644
--- a/pkgs/by-name/si/singular/package.nix
+++ b/pkgs/by-name/si/singular/package.nix
@@ -26,7 +26,8 @@
   latex2html,
   texinfo,
   texliveSmall,
-  enableDocs ? true,
+  # Error: while running example drawTropicalCurve from d2t_singular/tropical_lib.doc:610
+  enableDocs ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
 }:
 
 stdenv.mkDerivation rec {
@@ -54,6 +55,11 @@ stdenv.mkDerivation rec {
     "--with-ntl=${ntl}"
     "--with-flint=${flint}"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    # omalloc does not support pagesizes >= 16K
+    # https://github.com/Singular/Singular/blob/spielwiese/omalloc/configure.ac
+    "--disable-omalloc"
+  ]
   ++ lib.optionals enableDocs [
     "--enable-doc-build"
   ];
