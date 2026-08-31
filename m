From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_open-design:_fix_darwin_build_=E2=80=94_add_cctools?= =?utf-8?q?/xcbuild_for_better-sqlite3?=
Date: Mon, 31 Aug 2026 21:11:45 +0000
Message-ID: <558551.patch.6021f5d58aee@nixpkgs.nixlore.dev>
In-Reply-To: <558551@nixpkgs.nixlore.dev>
References: <558551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558551/commits/6021f5d58aeeef5891773e8cd899bfa892aa3aa4
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin failed in nixpkgs-review #558551 (only darwin job,
x86_64-linux/aarch64-linux passed). better-sqlite3 node-gyp rebuild
needs libtool/xcodebuild on Darwin — add cctools/xcbuild
conditionally via stdenv.hostPlatform.isDarwin, matching
bluesky-pds/renovate/session-desktop patterns.
---
 pkgs/by-name/op/open-design/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/open-design/package.nix b/pkgs/by-name/op/open-design/package.nix
index 00ff4aba06cc..8560aea5eabc 100644
--- a/pkgs/by-name/op/open-design/package.nix
+++ b/pkgs/by-name/op/open-design/package.nix
@@ -10,6 +10,8 @@
   python3,
   pkg-config,
   nix-update-script,
+  cctools,
+  xcbuild,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-design";
@@ -74,6 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     python3
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools
+    xcbuild
   ];
 
   env = {
