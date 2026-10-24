From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] awstats: enable strictDeps, enable structuredAttrs
Date: Sat, 24 Oct 2026 10:22:16 +0000
Message-ID: <578264.patch.cae5d479c543@nixpkgs.nixlore.dev>
In-Reply-To: <578264@nixpkgs.nixlore.dev>
References: <578264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578264/commits/cae5d479c5432105d30dee385c8fd366c1097d16
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awstats/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/aw/awstats/package.nix b/pkgs/by-name/aw/awstats/package.nix
index 200b0a26ec27..f82d1512c3fb 100644
--- a/pkgs/by-name/aw/awstats/package.nix
+++ b/pkgs/by-name/aw/awstats/package.nix
@@ -32,6 +32,8 @@ perlPackages.buildPerlPackage rec {
     TryTiny
   ];
 
+  strictDeps = true;
+
   preConfigure = ''
     touch Makefile.PL
     patchShebangs .
@@ -65,6 +67,8 @@ perlPackages.buildPerlPackage rec {
     mv docs "$doc/share/doc/awstats"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://www.awstats.org/docs/awstats_changelog.txt";
     description = "Real-time logfile analyzer to get advanced statistics";
