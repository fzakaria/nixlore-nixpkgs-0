From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/45] feedgnuplot: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:36:49 +0000
Message-ID: <492165.patch.7f58f61b4bba@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/7f58f61b4bba187cbac99ac32fff813d507efcd4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedgnuplot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feedgnuplot/package.nix b/pkgs/by-name/fe/feedgnuplot/package.nix
index b468221f8bbb..416a4fd61fd7 100644
--- a/pkgs/by-name/fe/feedgnuplot/package.nix
+++ b/pkgs/by-name/fe/feedgnuplot/package.nix
@@ -46,7 +46,7 @@ perlPackages.buildPerlPackage rec {
   ]);
 
   # Fontconfig error: Cannot load default config file
-  FONTCONFIG_FILE = fontsConf;
+  env.FONTCONFIG_FILE = fontsConf;
 
   postPatch = ''
     patchShebangs .
