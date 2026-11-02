From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Revert "sieve-editor-gui: Pin nodejs to nodejs22"
Date: Mon, 02 Nov 2026 14:14:50 +0000
Message-ID: <582246.patch.cad735ef8848@nixpkgs.nixlore.dev>
In-Reply-To: <582246@nixpkgs.nixlore.dev>
References: <582246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582246/commits/cad735ef8848bc6a57a168ea1d5f9cb4966a9ff0
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2b76436a65d29a2708e1de20c1e3e41339555fdf.
---
 pkgs/by-name/si/sieve-editor-gui/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
index b682173e3f82..658d2c5516fb 100644
--- a/pkgs/by-name/si/sieve-editor-gui/package.nix
+++ b/pkgs/by-name/si/sieve-editor-gui/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  nodejs_22,
   buildNpmPackage,
   fetchFromGitHub,
   electron,
@@ -34,9 +33,6 @@ buildNpmPackage {
   pname = "sieve-editor-gui";
   version = "0.6.1-unstable-2026-04-21";
 
-  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
-  nodejs = nodejs_22;
-
   src = fetchFromGitHub {
     owner = "thsmi";
     repo = "sieve";
