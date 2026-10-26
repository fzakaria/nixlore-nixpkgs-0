From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/41] feedgnuplot: enable strictDeps
Date: Mon, 26 Oct 2026 11:58:45 +0000
Message-ID: <579193.patch.8130a585af0a@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/8130a585af0ad80da2dc425a4cc18d1434fadfd6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedgnuplot/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feedgnuplot/package.nix b/pkgs/by-name/fe/feedgnuplot/package.nix
index 416a4fd61fd7..890c41098d9c 100644
--- a/pkgs/by-name/fe/feedgnuplot/package.nix
+++ b/pkgs/by-name/fe/feedgnuplot/package.nix
@@ -45,6 +45,8 @@ perlPackages.buildPerlPackage rec {
     StringShellQuote
   ]);
 
+  strictDeps = true;
+
   # Fontconfig error: Cannot load default config file
   env.FONTCONFIG_FILE = fontsConf;
 
@@ -57,7 +59,7 @@ perlPackages.buildPerlPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/feedgnuplot \
-        --prefix "PATH" ":" "$PATH" \
+        --prefix "PATH" ":" "$HOST_PATH" \
         --prefix "PERL5LIB" ":" "$PERL5LIB"
 
     installShellCompletion --bash --name feedgnuplot.bash completions/bash/feedgnuplot
