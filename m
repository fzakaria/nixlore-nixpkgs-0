From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnice: 0.1.23 -> 0.1.24
Date: Tue, 08 Sep 2026 17:48:28 +0000
Message-ID: <561344.patch.c50450401156@nixpkgs.nixlore.dev>
In-Reply-To: <561344@nixpkgs.nixlore.dev>
References: <561344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561344/commits/c50450401156ae9d5d8afc2e0c726472dc4c9447
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnice/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 5a0590c209f5..663b0b07d080 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   testers,
   fetchFromGitLab,
-  fetchpatch,
   nix-update-script,
   meson,
   ninja,
@@ -27,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnice";
-  version = "0.1.23";
+  version = "0.1.24";
 
   outputs = [
     "bin"
@@ -41,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libnice";
     repo = "libnice";
     tag = finalAttrs.version;
-    hash = "sha256-UPppE5kBois0jJwsHKefBC8iTfSIkPZXV6XnUBnEFn8=";
+    hash = "sha256-7y+yTf/kp4uy9LZCbcMisA1892csBjdXQU5mOVnrxRY=";
   };
 
   patches = [
@@ -51,12 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   # TODO: investigate what's wrong
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    (fetchpatch {
-      name = "freebsd.patch";
-      url = "https://gitlab.freedesktop.org/libnice/libnice/-/commit/479f0813a571ff035bf00de679db452a0441125b.patch";
-      hash = "sha256-rr8pAb8TjU85jYWUjsMMKkLxxXVE3B+IjfAyOw9suo0=";
-    })
-
     # https://gitlab.freedesktop.org/libnice/libnice/-/merge_requests/353
     ./musl.patch
   ];
