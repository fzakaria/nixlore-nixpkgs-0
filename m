From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openrsync: add update script
Date: Thu, 11 Jun 2026 17:42:56 +0000
Message-ID: <530801.patch.204daa866443@nixpkgs.nixlore.dev>
In-Reply-To: <530801@nixpkgs.nixlore.dev>
References: <530801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530801/commits/204daa866443f18e1e23cf59433acf29452f5e32
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/op/openrsync/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/openrsync/package.nix b/pkgs/by-name/op/openrsync/package.nix
index d9545aff3274..f741ecda5751 100644
--- a/pkgs/by-name/op/openrsync/package.nix
+++ b/pkgs/by-name/op/openrsync/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -18,6 +19,13 @@ stdenv.mkDerivation {
   # Uses oconfigure
   prefixKey = "PREFIX=";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=^VERSION_(\\d+)_(\\d+)_(\\d+.*)"
+      "--version=branch"
+    ];
+  };
+
   meta = {
     homepage = "https://www.openrsync.org/";
     description = "BSD-licensed implementation of rsync";
