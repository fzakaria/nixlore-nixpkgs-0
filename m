From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lash: delay assert behind eval of `meta`
Date: Mon, 21 Jul 2025 16:36:44 +0000
Message-ID: <427191.patch.07c441b8fee2@nixpkgs.nixlore.dev>
In-Reply-To: <427191@nixpkgs.nixlore.dev>
References: <427191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427191/commits/07c441b8fee23fde28347554c71df4cb6c3e7342
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows CI to evaluate `meta.platforms` to see that this package is
not supported on darwin. Working around the assert before that requires
much more hackery.

I'm not 100% sure whether the assert is needed, but it doesn't hurt to
keep it in this place.
---
 pkgs/by-name/la/lash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lash/package.nix b/pkgs/by-name/la/lash/package.nix
index c3ec6476b2a4..b5a69b2208f0 100644
--- a/pkgs/by-name/la/lash/package.nix
+++ b/pkgs/by-name/la/lash/package.nix
@@ -12,8 +12,6 @@
   readline,
 }:
 
-assert libuuid != null;
-
 stdenv.mkDerivation rec {
   pname = "lash";
   version = "0.5.4";
@@ -40,7 +38,9 @@ stdenv.mkDerivation rec {
     libxml2
     readline
   ];
-  propagatedBuildInputs = [ libuuid ];
+  propagatedBuildInputs =
+    assert libuuid != null;
+    [ libuuid ];
   NIX_LDFLAGS = "-lm -lpthread -luuid";
 
   postInstall = ''
