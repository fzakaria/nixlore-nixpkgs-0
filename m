From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megasync: 6.6.2.0 -> 6.7.0.3
Date: Sun, 08 Nov 2026 12:22:23 +0000
Message-ID: <584929.patch.7af4dca3a26f@nixpkgs.nixlore.dev>
In-Reply-To: <584929@nixpkgs.nixlore.dev>
References: <584929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584929/commits/7af4dca3a26fead952794510e273384fba4cf420
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35054afbec9fd48ee33121353d21bdc45413e462)
---
 pkgs/by-name/me/megasync/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
index 5249a73223e4..7645b13bacf1 100644
--- a/pkgs/by-name/me/megasync/package.nix
+++ b/pkgs/by-name/me/megasync/package.nix
@@ -34,13 +34,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "megasync";
-  version = "6.6.2.0";
+  version = "6.7.0.3";
 
   src = fetchFromGitHub rec {
     owner = "meganz";
     repo = "MEGAsync";
     tag = "v${finalAttrs.version}_Linux";
-    hash = "sha256-q3eaq3oZ1SUiZhUoML31GWjWsR8nQm9ec0tEa+AwrXg=";
+    hash = "sha256-LYrE/pLug6P34tko39whHi7RdMOcnTSgQVHVGvs+8Fc=";
     fetchSubmodules = false; # DesignTokensImporter cannot be fetched, see #1010 in github:meganz/megasync
     leaveDotGit = true;
     postFetch = ''
@@ -128,6 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_DESIGN_TOKENS_IMPORTER" false) # cannot be fetched
     (lib.cmakeBool "USE_BREAKPAD" false)
     (lib.cmakeBool "ENABLE_DESKTOP_APP_TESTS" false)
+    (lib.cmakeBool "MEGA_USE_WSUPLOAD" false) # disable experimental WebSocket-based uploads
   ];
 
   preFixup = ''
