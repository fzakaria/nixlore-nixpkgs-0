From: "Jonni Liljamo" <jonni@liljamo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] harec: 0.24.2 -> 0.25.2
Date: Mon, 14 Jul 2025 18:19:52 +0000
Message-ID: <425169.patch.d17a7f987537@nixpkgs.nixlore.dev>
In-Reply-To: <425169@nixpkgs.nixlore.dev>
References: <425169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425169/commits/d17a7f9875377471a7ac401afb9c557b68208de2
X-GitHub-Login: liljamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harec/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
index c80e8cb0126b..20ba5c34b9da 100644
--- a/pkgs/by-name/ha/harec/package.nix
+++ b/pkgs/by-name/ha/harec/package.nix
@@ -5,6 +5,7 @@
   lib,
   qbe,
   stdenv,
+  fetchpatch,
 }:
 let
   platform = lib.toLower stdenv.hostPlatform.uname.system;
@@ -19,15 +20,23 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "harec";
-  version = "0.24.2";
+  version = "0.25.2";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "harec";
     rev = finalAttrs.version;
-    hash = "sha256-YCUBdPYr/44stW9k54QoUEhNkti6ULJkVBphx7xhmKo=";
+    hash = "sha256-5+aYoO7khH1wfH0iC6ZiIVZ4Y11+TpIC4yaEEEC00GM=";
   };
 
+  patches = [
+    # Fix miscellaneous gcc warnings
+    (fetchpatch {
+      url = "https://git.sr.ht/~sircmpwn/harec/commit/31df27c26e026f3d934759f0e7b3ff105e7bf74c.patch";
+      hash = "sha256-in1MQjiNovlebGaykE8/aMEJkz+bRtlr5EYvCXW4jSA=";
+    })
+  ];
+
   nativeBuildInputs = [ qbe ];
 
   buildInputs = [ qbe ];
