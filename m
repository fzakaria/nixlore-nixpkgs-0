From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello-wayland: Fetch from upstream repository
Date: Thu, 15 Oct 2026 15:13:18 +0000
Message-ID: <574498.patch.a00173a2d150@nixpkgs.nixlore.dev>
In-Reply-To: <574498@nixpkgs.nixlore.dev>
References: <574498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574498/commits/a00173a2d15091cef8e15f4b752d86c0569e4877
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emersion/hello-wayland is now a mirror of https://gitlab.freedesktop.org/emersion/hello-wayland according to the description on GitHub and the link in the README.md file, so switch to it.

I checked that the same commit with the same hash can be fetched from the new repository.
---
 pkgs/by-name/he/hello-wayland/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hello-wayland/package.nix b/pkgs/by-name/he/hello-wayland/package.nix
index 2c66e2e76d8d..d0d9bbb9abcf 100644
--- a/pkgs/by-name/he/hello-wayland/package.nix
+++ b/pkgs/by-name/he/hello-wayland/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitHub,
+  fetchFromGitLab,
   imagemagick,
   pkg-config,
   wayland-scanner,
@@ -14,7 +14,8 @@ stdenv.mkDerivation {
   pname = "hello-wayland";
   version = "0-unstable-2026-04-14";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
     owner = "emersion";
     repo = "hello-wayland";
     rev = "14231ae0a7f12e0041e81f749ae509d07e88fbe5";
@@ -44,7 +45,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Hello world Wayland client";
-    homepage = "https://github.com/emersion/hello-wayland";
+    homepage = "https://gitlab.freedesktop.org/emersion/hello-wayland";
     maintainers = with lib.maintainers; [ qyliss ];
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
