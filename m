From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/53] markdown2html-converter: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:28 +0000
Message-ID: <598188.patch.ca300daf4f9f@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/ca300daf4f9f897609420d295c227c78f151b412
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markdown2html-converter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/markdown2html-converter/package.nix b/pkgs/by-name/ma/markdown2html-converter/package.nix
index 58591715191a..4bbfc8e57746 100644
--- a/pkgs/by-name/ma/markdown2html-converter/package.nix
+++ b/pkgs/by-name/ma/markdown2html-converter/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -21,6 +22,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     changelog = "https://github.com/magiclen/markdown2html-converter/releases/tag/v${finalAttrs.version}";
     description = "Tool for converting a Markdown file to a single HTML file with built-in CSS and JS";
