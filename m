From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/41] awstats: enable strictDeps, enable structuredAttrs
Date: Mon, 26 Oct 2026 11:59:15 +0000
Message-ID: <579193.patch.30645b64ae98@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/30645b64ae9801835e7acd56e1599bfcb3c069fd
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
