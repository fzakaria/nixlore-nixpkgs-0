From: "snehasishcodes" <snehasishcodes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] better-screenshots: format nix files
Date: Wed, 04 Mar 2026 11:07:15 +0000
Message-ID: <496538.patch.e91d096b0fdb@nixpkgs.nixlore.dev>
In-Reply-To: <496538@nixpkgs.nixlore.dev>
References: <496538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496538/commits/e91d096b0fdb4ac3eb5e71bfe545779ade01b7ad
X-GitHub-Login: snhsish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/better-screenshots/default.nix       | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/better-screenshots/default.nix b/pkgs/applications/misc/better-screenshots/default.nix
index efc12bad4a26..8f80269fc8f4 100644
--- a/pkgs/applications/misc/better-screenshots/default.nix
+++ b/pkgs/applications/misc/better-screenshots/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, grim
-, slurp
-, wl-clipboard
-, makeWrapper
-, click
-, pillow
-, toml
-, pyyaml
-, requests
-, setuptools
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  grim,
+  slurp,
+  wl-clipboard,
+  makeWrapper,
+  click,
+  pillow,
+  toml,
+  pyyaml,
+  requests,
+  setuptools,
 }:
 
 buildPythonPackage {
@@ -40,7 +41,13 @@ buildPythonPackage {
 
   postInstall = ''
     wrapProgram $out/bin/better-screenshots \
-      --prefix PATH : "${lib.makeBinPath [ grim slurp wl-clipboard ]}"
+      --prefix PATH : "${
+        lib.makeBinPath [
+          grim
+          slurp
+          wl-clipboard
+        ]
+      }"
   '';
 
   meta = with lib; {
