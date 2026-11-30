From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docuseal: enable strictDeps, structuredAttrs
Date: Mon, 30 Nov 2026 14:52:45 +0000
Message-ID: <595600.patch.1e2e662af89b@nixpkgs.nixlore.dev>
In-Reply-To: <595600@nixpkgs.nixlore.dev>
References: <595600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595600/commits/1e2e662af89b29d302d126833fa057a7a071b16b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docuseal/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
index ddcde1354d3b..ce534fb0a0b2 100644
--- a/pkgs/by-name/do/docuseal/package.nix
+++ b/pkgs/by-name/do/docuseal/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
       finalAttrs.rubyEnv
     ];
 
+    strictDeps = true;
+
     RAILS_ENV = "production";
     NODE_ENV = "production";
 
@@ -75,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
 
       runHook postInstall
     '';
+
+    __structuredAttrs = true;
   };
 
   buildInputs = [ finalAttrs.rubyEnv ];
@@ -95,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ./* $out
     cp -r ${finalAttrs.docusealWeb}/* $out/public/packs
 
-    bundle exec bootsnap precompile --gemfile app/ lib/
+    ${finalAttrs.rubyEnv}/bin/bundle exec bootsnap precompile --gemfile app/ lib/
 
     runHook postInstall
   '';
