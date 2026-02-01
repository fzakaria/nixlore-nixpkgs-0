From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] highscore-unwrapped: 0-unstable-2026-01-01 -> 0-unstable-2026-02-01
Date: Sun, 01 Feb 2026 13:48:29 +0000
Message-ID: <485938.patch.bcdb329ffb71@nixpkgs.nixlore.dev>
In-Reply-To: <485938@nixpkgs.nixlore.dev>
References: <485938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485938/commits/bcdb329ffb71c60343791ab7834382bc639f7fd8
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-unwrapped/package.nix b/pkgs/by-name/hi/highscore-unwrapped/package.nix
index 1a309c758d21..81e454f9ee1a 100644
--- a/pkgs/by-name/hi/highscore-unwrapped/package.nix
+++ b/pkgs/by-name/hi/highscore-unwrapped/package.nix
@@ -46,14 +46,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-unwrapped";
-  version = "0-unstable-2026-01-01";
+  version = "0-unstable-2026-02-01";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "highscore";
-    rev = "c9f537e06414a32632e9f9d7a73d9028b788f275";
-    hash = "sha256-6sBfjVFIFg0w3apzJBYMYEIjTavnOAE0YK3ayzoyDks=";
+    rev = "281d8e1d7d9abaa8452b869d1d52d4a933a00d26";
+    hash = "sha256-HQD8Dge/nSvIDgiekCxHzCmRl4cO98Er8X24ZoP8OiQ=";
   };
 
   patches = [
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace meson.build --replace-fail \
-      "run_command('git', 'rev-parse', '--short', 'HEAD').stdout().strip()" \
+      "run_command('git', 'rev-parse', '--short', 'HEAD', check: false).stdout().strip()" \
       "'${finalAttrs.src.rev}'"
   '';
 
