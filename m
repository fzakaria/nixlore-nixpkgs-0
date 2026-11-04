From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openjdk: always pass --build/--host to configure
Date: Wed, 04 Nov 2026 20:17:00 +0000
Message-ID: <583311.patch.29e17846ae68@nixpkgs.nixlore.dev>
In-Reply-To: <583311@nixpkgs.nixlore.dev>
References: <583311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583311/commits/29e17846ae6872cc40c20e7e3c6157ee6e9dfbb8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 1bc0ebeb6708d, `${if atLeast17 then "configurePlatforms" else null}`
became `configurePlatforms = lib.optionals atLeast17 [ ... ]`.

For JDK 8 and 11 that replaced stdenv's cross default with an empty list.

Cross builds then failed with:

    configure: error: cannot run C compiled programs.

We can just pass the platforms for every version. Everything works.
---
 pkgs/development/compilers/openjdk/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 408e61650e2f..1861742de738 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -307,7 +307,7 @@ stdenv.mkDerivation (finalAttrs: {
   # JDK's build system attempts to specifically detect
   # and special-case WSL, and we don't want it to do that,
   # so pass the correct platform names explicitly
-  configurePlatforms = lib.optionals atLeast17 [
+  configurePlatforms = [
     "build"
     "host"
   ];
