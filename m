From: "User-Aditya-Dhyani" <218492597+User-Aditya-Dhyani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sg3_utils: 1.48 -> 1.49
Date: Thu, 30 Jul 2026 20:02:38 +0000
Message-ID: <547516.patch.81ce659e5091@nixpkgs.nixlore.dev>
In-Reply-To: <547516@nixpkgs.nixlore.dev>
References: <547516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547516/commits/81ce659e50912ec1a96539c9879002d07d2e4c97
X-GitHub-Login: User-Aditya-Dhyani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #547002
Changelog:
  https://sg.danny.cz/sg/p/sg3_utils.ChangeLog

References:
  https://github.com/doug-gilbert/sg3_utils/pull/83
  https://bugzilla.redhat.com/show_bug.cgi?id=2502845
  https://www.linuxfromscratch.org/blfs/view/git/general/sg3_utils.html

The home page of the author has version 1.49 released. Updates are released more often on the author's own page than the github mirror.
The CVE-2026-16313 has been corrected via code submitted in PR#83 on doug-gilbert's github mirror for sg3_utils. This code has been added to version 1.49 as per the changelog.

Added [autoreconfHook] to nativeBuildInputs:
  unlike version 1.48, version 1.49 is missing a configure script so autoreconf was required to produce a configuration for building the package.
  this is in line with installation instructions for sg3_utils v1.49 available on linuxfromscratch(see References).
---
 pkgs/by-name/sg/sg3_utils/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sg/sg3_utils/package.nix b/pkgs/by-name/sg/sg3_utils/package.nix
index 394342eaf4fc..3efa1787c539 100644
--- a/pkgs/by-name/sg/sg3_utils/package.nix
+++ b/pkgs/by-name/sg/sg3_utils/package.nix
@@ -2,15 +2,16 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sg3_utils";
-  version = "1.48";
+  version = "1.49";
 
   src = fetchurl {
     url = "https://sg.danny.cz/sg/p/sg3_utils-${finalAttrs.version}.tgz";
-    sha256 = "sha256-1itsPPIDkPpzVwRDkAhBZtJfHZMqETXEULaf5cKD13M=";
+    sha256 = "sha256-hLpQlRCN2Xz7VU17OHIfKqK0P8H5PPgqvW7+TJ2iIKc=";
   };
 
   postPatch = ''
@@ -18,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '/usr/bin/sg_' "$out/bin/sg_"
   '';
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   outputs = [
     "out"
     "man"
