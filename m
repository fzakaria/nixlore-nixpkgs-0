From: "Felix Leitz" <felix.leitz@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sieve-editor-gui: Pin nodejs to nodejs22
Date: Tue, 26 May 2026 14:19:02 +0000
Message-ID: <524458.patch.b2eada3a0529@nixpkgs.nixlore.dev>
In-Reply-To: <524458@nixpkgs.nixlore.dev>
References: <524458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524458/commits/b2eada3a0529a5b2d73a76e3218bd9785fe1790a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>
(cherry picked from commit 2b76436a65d29a2708e1de20c1e3e41339555fdf)
---
 pkgs/by-name/si/sieve-editor-gui/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
index 0ae4fdf4b224..248ffd1f2968 100644
--- a/pkgs/by-name/si/sieve-editor-gui/package.nix
+++ b/pkgs/by-name/si/sieve-editor-gui/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  nodejs_22,
   buildNpmPackage,
   fetchFromGitHub,
   electron,
@@ -32,6 +33,9 @@ buildNpmPackage {
   pname = "sieve-editor-gui";
   version = "0.6.1-unstable-2025-03-12";
 
+  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
+  nodejs = nodejs_22;
+
   src = fetchFromGitHub {
     owner = "thsmi";
     repo = "sieve";
