From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook2x: enable structuredAttrs, use --replace-fail
Date: Tue, 24 Nov 2026 12:10:42 +0000
Message-ID: <592543.patch.b324f0b607da@nixpkgs.nixlore.dev>
In-Reply-To: <592543@nixpkgs.nixlore.dev>
References: <592543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592543/commits/b324f0b607daec2db58d8d7733d1239999410b79
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook2x/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
index 3413918f9499..dbf3b3d49c86 100644
--- a/pkgs/by-name/do/docbook2x/package.nix
+++ b/pkgs/by-name/do/docbook2x/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Broken substitution is used for `perl/config.pl', which leaves literal
     # `$prefix' in it.
     substituteInPlace "perl/config.pl"       \
-      --replace '${"\$" + "{prefix}"}' "$out"
+      --replace-fail '${"\$" + "{prefix}"}' "$out"
   '';
 
   doCheck = false; # fails a lot of tests
@@ -89,6 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
       "${gnused}/bin"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     longDescription = ''
       docbook2X is a software package that converts DocBook documents
