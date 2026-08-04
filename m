From: "Felix Kimmel" <91203390+TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.mkhl.shfmt: do not set default `shfmt` path
Date: Tue, 04 Aug 2026 08:26:27 +0000
Message-ID: <549057.patch.bfbe5ae48471@nixpkgs.nixlore.dev>
In-Reply-To: <549057@nixpkgs.nixlore.dev>
References: <549057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549057/commits/bfbe5ae48471fb6a2b160bca32269f42a9e2d412
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/mkhl.shfmt/default.nix     | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix b/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
index 678b3ec01d40..cf9ffba065bd 100644
--- a/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
   vscode-utils,
-  jq,
   shfmt,
-  moreutils,
 }:
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
@@ -13,10 +11,9 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-Mff3ZpxnLp/cEB17T0KGZ4GWG8jN4VxrfR/wIEi2ouM=";
   };
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    ${lib.getExe jq} '.contributes.configuration.properties."shfmt.executablePath".default = "${lib.getExe shfmt}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
-  '';
+  buildInputs = [
+    shfmt
+  ];
 
   meta = {
     description = "Extension uses shfmt to provide a formatter for shell script documents";
