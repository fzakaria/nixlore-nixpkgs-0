From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] agg: switch to replace-fail
Date: Tue, 21 Apr 2026 16:35:33 +0000
Message-ID: <512135.patch.4758c6098f96@nixpkgs.nixlore.dev>
In-Reply-To: <512135@nixpkgs.nixlore.dev>
References: <512135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512135/commits/4758c6098f9650ee240aa2d979a35a9aaeb08337
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ag/agg/package.nix b/pkgs/by-name/ag/agg/package.nix
index 698b2ff62037..0af697f604ce 100644
--- a/pkgs/by-name/ag/agg/package.nix
+++ b/pkgs/by-name/ag/agg/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace include/agg_renderer_outline_aa.h \
-      --replace 'line_profile_aa& profile() {' 'const line_profile_aa& profile() {'
+      --replace-fail 'line_profile_aa& profile() {' 'const line_profile_aa& profile() {'
   '';
 
   # fix build with new automake, from Gentoo ebuild
