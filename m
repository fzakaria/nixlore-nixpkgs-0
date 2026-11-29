From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] azahar: add bin/azahar on darwin
Date: Sun, 29 Nov 2026 02:05:56 +0000
Message-ID: <594842.patch.ac635c6206c5@nixpkgs.nixlore.dev>
In-Reply-To: <594842@nixpkgs.nixlore.dev>
References: <594842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594842/commits/ac635c6206c575654cff235cb605d0e03e7f53b1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/az/azahar/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index b800d78c064c..78dd5d894dee 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -177,8 +177,15 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/Applications $out/bin
 
-    cp ./bin/Release/${finalAttrs.pname}-room $out/bin
-    cp -r ./bin/Release/${finalAttrs.pname}.app $out/Applications
+    cp ./bin/Release/azahar-room $out/bin
+    cp -r ./bin/Release/azahar.app $out/Applications
+
+    # launch through the bundle, the app warns when run directly
+    cat << EOF > $out/bin/azahar
+    #!${stdenv.shell}
+    exec open -na "$out/Applications/azahar.app" --args "\$@"
+    EOF
+    chmod +x $out/bin/azahar
 
     runHook postInstall
   '';
