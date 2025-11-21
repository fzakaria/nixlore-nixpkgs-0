From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpinator: 1.8.10 -> 2.0.0
Date: Fri, 21 Nov 2025 19:57:19 +0000
Message-ID: <463846.patch.e47eb48d6dde@nixpkgs.nixlore.dev>
In-Reply-To: <463846@nixpkgs.nixlore.dev>
References: <463846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463846/commits/e47eb48d6dde4de151ac957be9f07fa593120bbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/warpinator/compare/1.8.10...2.0.0
---
 pkgs/by-name/wa/warpinator/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index effc1b047dde..9c98fd41d2a8 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -15,6 +15,7 @@
   glib,
   gitUpdater,
   bubblewrap,
+  xapp-symbolic-icons,
 }:
 
 let
@@ -42,13 +43,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "warpinator";
-  version = "1.8.10";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "warpinator";
     rev = version;
-    hash = "sha256-OSZYjCnFIHmWCwVcWP1MLmezt5HL4Njf0WMyCRmPP58=";
+    hash = "sha256-R6ccyZLXwxvhvRCDguxufzXfVq5tzrPEtBbXgdO6AoI=";
   };
 
   nativeBuildInputs = [
@@ -89,6 +90,12 @@ stdenv.mkDerivation rec {
       --replace-fail 'GLib.find_program_in_path("bwrap")' "True"
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}"
+    )
+  '';
+
   passthru.updateScript = gitUpdater {
     ignoredVersions = "^master.*";
   };
