From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libinput: modernize, clean-up
Date: Fri, 06 Nov 2026 19:16:41 +0000
Message-ID: <584133.patch.2d799f8b5d22@nixpkgs.nixlore.dev>
In-Reply-To: <584133@nixpkgs.nixlore.dev>
References: <584133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584133/commits/2d799f8b5d22e38e77e7f05d1ae5dc7db004de12
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- drop unused maintainer list

- rec -> finalAttrs: https://github.com/NixOS/nixpkgs/issues/315337

- rev -> tag

- use lib.mesonOption where possible
---
 pkgs/by-name/li/libinput/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libinput/package.nix b/pkgs/by-name/li/libinput/package.nix
index 86f6e6d4d501..b09cee98326a 100644
--- a/pkgs/by-name/li/libinput/package.nix
+++ b/pkgs/by-name/li/libinput/package.nix
@@ -51,7 +51,7 @@ let
     '';
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libinput";
   version = "1.31.3";
 
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.freedesktop.org";
     owner = "libinput";
     repo = "libinput";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-2l+YGD1AFTwJRouMg0d3nQX+2me6A4yOB4g2WE2H//g=";
   };
 
@@ -131,7 +131,7 @@ stdenv.mkDerivation rec {
     "--libexecdir=${placeholder "bin"}/libexec"
   ]
   ++ lib.optionals stdenv.hostPlatform.isBSD [
-    "-Depoll-dir=${epoll-shim}"
+    (lib.mesonOption "epoll-dir" epoll-shim)
   ];
 
   doCheck = testsSupport && stdenv.hostPlatform == stdenv.buildPlatform;
@@ -163,12 +163,11 @@ stdenv.mkDerivation rec {
     homepage = "https://www.freedesktop.org/wiki/Software/libinput/";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
-    maintainers = [ ];
     teams = [ lib.teams.freedesktop ];
-    changelog = "https://gitlab.freedesktop.org/libinput/libinput/-/releases/${version}";
+    changelog = "https://gitlab.freedesktop.org/libinput/libinput/-/releases/${finalAttrs.src.tag}";
     badPlatforms = [
       # Mandatory shared library.
       lib.systems.inspect.platformPatterns.isStatic
     ];
   };
-}
+})
