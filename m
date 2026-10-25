From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gforth: mark overwritten swig as broken due to pcre removal
Date: Sun, 25 Oct 2026 16:50:16 +0000
Message-ID: <578893.patch.e0bec7083930@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893/commits/e0bec708393046d55ab4f58388263d84775d6d54
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gforth/swig.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gf/gforth/swig.nix b/pkgs/by-name/gf/gforth/swig.nix
index 0e5eef7276e0..c13d24743f18 100644
--- a/pkgs/by-name/gf/gforth/swig.nix
+++ b/pkgs/by-name/gf/gforth/swig.nix
@@ -1,12 +1,12 @@
 {
   swig,
-  pcre,
+  pcre2,
   fetchFromGitHub,
 }:
 
 ## for updating to SWIG 4, see
 ## https://github.com/GeraldWodni/swig/pull/6
-(swig.overrideAttrs (old: {
+swig.overrideAttrs (old: {
   version = "3.0.9-forth";
 
   src = fetchFromGitHub {
@@ -18,6 +18,7 @@
 
   configureFlags = old.configureFlags ++ [ "--with-forth=yes" ];
 
-  env.PCRE_CONFIG = "${pcre.dev}/bin/pcre-config";
-})).override
-  { pcre2 = pcre; }
+  env.PCRE_CONFIG = "${pcre2.dev}/bin/pcre-config";
+
+  meta.broken = true; # stuck on legacy pcre
+})
