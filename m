From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbmenugen: enable strictDeps, enable structuredAttrs
Date: Sat, 24 Oct 2026 10:32:31 +0000
Message-ID: <578272.patch.ad267a057cda@nixpkgs.nixlore.dev>
In-Reply-To: <578272@nixpkgs.nixlore.dev>
References: <578272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578272/commits/ad267a057cda8ce96ac5f6f652189872b2a5554b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbmenugen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fb/fbmenugen/package.nix b/pkgs/by-name/fb/fbmenugen/package.nix
index 9d9fe7d7b1a5..e52fa66d912e 100644
--- a/pkgs/by-name/fb/fbmenugen/package.nix
+++ b/pkgs/by-name/fb/fbmenugen/package.nix
@@ -49,6 +49,8 @@ perlPackages.buildPerlPackage rec {
     xmessage
   ];
 
+  strictDeps = true;
+
   dontConfigure = true;
 
   dontBuild = true;
@@ -70,6 +72,8 @@ perlPackages.buildPerlPackage rec {
 
   passthru.updateScript = gitUpdater { };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/trizen/fbmenugen";
     description = "Simple menu generator for the Fluxbox Window Manager";
