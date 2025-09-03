From: "Emily Lange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] calibre: prevent ninja build
Date: Wed, 03 Sep 2025 03:25:13 +0000
Message-ID: <439761.patch.bb733d678d51@nixpkgs.nixlore.dev>
In-Reply-To: <439761@nixpkgs.nixlore.dev>
References: <439761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439761/commits/bb733d678d5129c6bac07765aa304d0d8f7da334
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ninja is leaking into the build closure, which causes its build hook to
be run, but calibre does not use ninja.

It is currently unclear to me (mweinelt) how the leak is happening.
---
 pkgs/by-name/ca/calibre/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 39927d95c0e8..8d887c7026f5 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUseQmakeConfigure = true;
   dontUseCmakeConfigure = true;
+  dontUseNinjaBuild = true;
 
   nativeBuildInputs = [
     cmake
