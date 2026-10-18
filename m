From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] audiobookshelf: build server with tsc
Date: Sun, 18 Oct 2026 23:16:40 +0000
Message-ID: <575784.patch.11793a664fa3@nixpkgs.nixlore.dev>
In-Reply-To: <575784@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784/commits/11793a664fa3e66a6155fc306af1a158f91b4b86
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 22c2eeec0bf7..0a43e5266c72 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -9,6 +9,7 @@
   nunicode,
   util-linux,
   python3,
+  typescript_5,
   getopt,
   nixosTests,
   nix-update-script,
@@ -43,21 +44,25 @@ buildNpmPackage (finalAttrs: {
   inherit nodejs;
 
   buildInputs = [ util-linux ];
-  nativeBuildInputs = [ python3 ];
+  nativeBuildInputs = [
+    python3
+    typescript_5
+  ];
 
-  dontNpmBuild = true;
+  npmBuildScript = "build:server";
   npmInstallFlags = [ "--omit=dev" ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/opt/client
-    cp -r index.js server package* node_modules $out/opt/
+    mkdir -p $out/opt/{client,dist-server}
+    cp -r dist-server/{index.js,package.json,server} $out/opt/dist-server/
+    cp -r node_modules package.json $out/opt/
     cp -r ${finalAttrs.passthru.client} $out/opt/client/dist
     mkdir $out/bin
 
     echo '${wrapper}' > $out/bin/audiobookshelf
-    echo "  exec ${finalAttrs.nodejs}/bin/node $out/opt/index.js" >> $out/bin/audiobookshelf
+    echo "  exec ${finalAttrs.nodejs}/bin/node $out/opt/dist-server/index.js" >> $out/bin/audiobookshelf
 
     chmod +x $out/bin/audiobookshelf
 
