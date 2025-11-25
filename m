From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hypnotix: 5.3 -> 5.4
Date: Tue, 25 Nov 2025 14:30:40 +0000
Message-ID: <464948.patch.adc8b67ffdbc@nixpkgs.nixlore.dev>
In-Reply-To: <464948@nixpkgs.nixlore.dev>
References: <464948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464948/commits/adc8b67ffdbca5e839a320a40c428f05440f80b4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/hypnotix/compare/5.3...5.4
---
 pkgs/by-name/hy/hypnotix/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypnotix/package.nix b/pkgs/by-name/hy/hypnotix/package.nix
index 8971f4de0683..202fbd131934 100644
--- a/pkgs/by-name/hy/hypnotix/package.nix
+++ b/pkgs/by-name/hy/hypnotix/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   replaceVars,
   xapp,
+  xapp-symbolic-icons,
   circle-flags,
   gettext,
   gobject-introspection,
@@ -15,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hypnotix";
-  version = "5.3";
+  version = "5.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "hypnotix";
     tag = version;
-    hash = "sha256-KJqGdBqeNtXYO3XOQvRJs4ie8jK4Hyv+YS86PB0dnOM=";
+    hash = "sha256-aLcuRg6I1PaHBKyHMEV+TYOM82wb1hPVzMuF0SZixs8=";
   };
 
   patches = [
@@ -81,6 +82,7 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/hypnotix \
       --prefix PATH : "${lib.makeBinPath [ yt-dlp ]}" \
       --prefix PYTHONPATH : "$program_PYTHONPATH" \
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}" \
       ''${gappsWrapperArgs[@]}
   '';
 
