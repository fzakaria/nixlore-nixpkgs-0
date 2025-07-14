From: "Jonni Liljamo" <jonni@liljamo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harec: 0.24.2 -> 0.25.2
Date: Mon, 14 Jul 2025 18:32:47 +0000
Message-ID: <425176.patch.1d50ccea09b0@nixpkgs.nixlore.dev>
In-Reply-To: <425176@nixpkgs.nixlore.dev>
References: <425176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425176/commits/1d50ccea09b0af3e005fd11c7bcce55470c46a16
X-GitHub-Login: liljamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harec/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
index c80e8cb0126b..d47b0085cab9 100644
--- a/pkgs/by-name/ha/harec/package.nix
+++ b/pkgs/by-name/ha/harec/package.nix
@@ -19,13 +19,13 @@ let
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
 
   nativeBuildInputs = [ qbe ];
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postConfigure = ''
     ln -s configs/${platform}.mk config.mk
+    echo "CFLAGS := \$(CFLAGS) -Wno-maybe-uninitialized" >> config.mk
   '';
 
   passthru = {
