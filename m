From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] givaro: unbreak on darwin
Date: Sat, 14 Feb 2026 01:01:17 +0000
Message-ID: <490270.patch.bbafd7df0e88@nixpkgs.nixlore.dev>
In-Reply-To: <490270@nixpkgs.nixlore.dev>
References: <490270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490270/commits/bbafd7df0e88cc0a0ad3d3f124e919c736f452ab
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/givaro/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gi/givaro/package.nix b/pkgs/by-name/gi/givaro/package.nix
index 610f6d397713..091328138536 100644
--- a/pkgs/by-name/gi/givaro/package.nix
+++ b/pkgs/by-name/gi/givaro/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   automake,
   autoconf,
   libtool,
@@ -22,6 +23,11 @@ stdenv.mkDerivation rec {
   patches = [
     # skip gmp version check for cross-compiling, our version is new enough
     ./skip-gmp-check.patch
+    (fetchpatch2 {
+      name = "libc++-support.patch";
+      url = "https://github.com/linbox-team/givaro/commit/464d53db36038c36a72bbad48c97bc141f62e161.diff?full_index=1";
+      hash = "sha256-aI9PPjIQCvt9QKywxid+FVx71Buo8d6U7d+PLsKR4+k=";
+    })
   ];
 
   enableParallelBuilding = true;
