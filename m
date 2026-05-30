From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wml: migrate to pcre2
Date: Sat, 30 May 2026 21:56:47 +0000
Message-ID: <526143.patch.7026693330a9@nixpkgs.nixlore.dev>
In-Reply-To: <526143@nixpkgs.nixlore.dev>
References: <526143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526143/commits/7026693330a9d4d1b37735e1bf9fe7eb23911300
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream Link: https://github.com/thewml/website-meta-language/commit/673e78b37887f4d40c422759d634913c52e7334d

Tracking Link: https://github.com/NixOS/nixpkgs/issues/356387

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wm/wml/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wm/wml/package.nix b/pkgs/by-name/wm/wml/package.nix
index a2f0346c40c2..6539b55b6f95 100644
--- a/pkgs/by-name/wm/wml/package.nix
+++ b/pkgs/by-name/wm/wml/package.nix
@@ -5,7 +5,7 @@
   lynx,
   makeBinaryWrapper,
   ncurses,
-  pcre,
+  pcre2,
   perl,
   perlPackages,
   stdenv,
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wml";
-  version = "2.32.0-unstable-2025-12-23";
+  version = "2.32.0-unstable-2026-05-08";
 
   src = fetchFromGitHub {
     owner = "thewml";
     repo = "website-meta-language";
-    rev = "de200ecef0b2a64553799b1d83dfa65580d0bc16";
-    hash = "sha256-okeDaCX4Pp5qVFfHmaz+keagX6vgzFTtGoiim/pW6IA=";
+    rev = "673e78b37887f4d40c422759d634913c52e7334d";
+    hash = "sha256-rAxVha2Y16tEF+rLqebbAgBVPNrxYhNhvXnQ6/Oq1bg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = perlDeps ++ [
     ncurses
-    pcre
+    pcre2
     perl
   ];
 
