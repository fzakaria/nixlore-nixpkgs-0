From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redocly: 2.17.0 -> 2.46.0
Date: Fri, 07 Aug 2026 15:35:28 +0000
Message-ID: <550221.patch.e2b5b3aa05af@nixpkgs.nixlore.dev>
In-Reply-To: <550221@nixpkgs.nixlore.dev>
References: <550221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550221/commits/e2b5b3aa05afc6c6a615bf2b7125497ad16bdeee
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redocly/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index 28fa48899ef7..51334f50c1c7 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -9,28 +9,25 @@
 
 buildNpmPackage rec {
   pname = "redocly";
-  version = "2.17.0";
+  version = "2.46.0";
 
   src = fetchFromGitHub {
     owner = "Redocly";
     repo = "redocly-cli";
     rev = "@redocly/cli@${version}";
-    hash = "sha256-bhM8CIKmZ3p96DViHVieMmUXOtkhs0+nhQs4naIgQVY=";
+    hash = "sha256-IdMeWY3MXHHoejWh2ZcskdzhUn0Ez3S9oxRx1uTKAWc=";
   };
 
-  npmDepsHash = "sha256-iWyFuyZJOW2/F1gE2nA601IlgXpYXeK31gwI+SfxRuY=";
+  npmDepsHash = "sha256-62S71SBbSSADzzHapCmY2r98bLmRbokaxZU5l1x1cFA=";
 
   npmBuildScript = "prepare";
 
-  postBuild = ''
-    npm --prefix packages/cli run copy-assets
-  '';
-
+  # The CLI is bundled into packages/cli/lib by the `prepare` script (esbuild,
+  # self-contained). That output directory is git-ignored, so `npm pack` drops
+  # it during install; copy it back into the installed package.
   postInstall = ''
-    rm $out/lib/node_modules/@redocly/cli/node_modules/@redocly/{cli,openapi-core,respect-core}
-    cp -R packages/cli $out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli
-    cp -R packages/core $out/lib/node_modules/@redocly/cli/node_modules/@redocly/openapi-core
-    cp -R packages/respect-core $out/lib/node_modules/@redocly/cli/node_modules/@redocly/respect-core
+    cliDir="$out/lib/node_modules/@redocly/cli/packages/cli"
+    cp -R packages/cli/lib "$cliDir/lib"
 
     # Create a wrapper script to force the correct command name (Nodejs uses argv[1] for command name)
     mkdir -p $out/bin
@@ -43,7 +40,7 @@ buildNpmPackage rec {
     process.env.REDOCLY_TELEMETRY = process.env.REDOCLY_TELEMETRY || "off";
     process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE = process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE || "true";
 
-    require('$out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli/bin/cli.js');
+    import('$cliDir/bin/cli.js');
     EOF
     chmod +x $out/bin/redocly
   '';
