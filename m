From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackmagic: update source repo
Date: Wed, 04 Nov 2026 04:30:29 +0000
Message-ID: <582984.patch.f71b103cfe64@nixpkgs.nixlore.dev>
In-Reply-To: <582984@nixpkgs.nixlore.dev>
References: <582984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582984/commits/f71b103cfe64d6d57bab71c4281daa9467b14d7d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [original repository](https://github.com/blackmagic-debug/blackmagic)
was archived on 7 March 2026.

The project has moved to [Codeberg](https://codeberg.org/blackmagic-debug/blackmagic).
---
 pkgs/by-name/bl/blackmagic/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/blackmagic/package.nix b/pkgs/by-name/bl/blackmagic/package.nix
index cc1d0d6963b6..d62db007d108 100644
--- a/pkgs/by-name/bl/blackmagic/package.nix
+++ b/pkgs/by-name/bl/blackmagic/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  fetchFromCodeberg,
   fetchFromGitHub,
   gcc-arm-embedded-13,
   pkg-config,
@@ -14,8 +15,8 @@
   udevCheckHook,
 }:
 let
-  libopencm3Src = fetchFromGitHub {
-    owner = "libopencm3";
+  libopencm3Src = fetchFromCodeberg {
+    owner = "blackmagic-debug";
     repo = "libopencm3";
     rev = "8a96a9d95a8e5c187a53652540b25a8f4d73a432";
     hash = "sha256-PylP95hpPeg3rqfelHW9qz+pi/qOP60RfvkurxbkWDs=";
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
   # `git describe --always`
   firmwareVersion = "v${version}";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "blackmagic-debug";
     repo = "blackmagic";
     rev = firmwareVersion;
@@ -131,7 +132,7 @@ stdenv.mkDerivation rec {
       directory.  It also places the FTDI version of the blackmagic
       executable in the bin directory.
     '';
-    homepage = "https://github.com/blacksphere/blackmagic";
+    homepage = "https://codeberg.org/blackmagic-debug/blackmagic";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       pjones
