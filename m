From: "me-it-is" <188520719+me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: fix gpu acceleration
Date: Mon, 01 Sep 2025 05:09:21 +0000
Message-ID: <439068.patch.7abac23c6b3e@nixpkgs.nixlore.dev>
In-Reply-To: <439068@nixpkgs.nixlore.dev>
References: <439068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439068/commits/7abac23c6b3ec0a5a36a5be0e233720d458ecbfa
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index cd1bb274a6ee..e5ec637830d8 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -29,6 +29,7 @@
   unstableGitUpdater,
   apple-sdk_14,
   libtommath,
+  libGL,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -143,6 +144,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = unstableGitUpdater { };
 
+  postFixup = ''
+    wrapProgram $out/bin/Ladybird \
+      --set LD_LIBRARY_PATH ${
+        lib.makeLibraryPath [
+          libGL
+        ]
+      }
+  '';
+
   meta = {
     description = "Browser using the SerenityOS LibWeb engine with a Qt or Cocoa GUI";
     homepage = "https://ladybird.org";
