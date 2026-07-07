From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] espeakedit: add missing runHooks
Date: Tue, 07 Jul 2026 21:54:13 +0000
Message-ID: <539391.patch.38b6207b9eec@nixpkgs.nixlore.dev>
In-Reply-To: <539391@nixpkgs.nixlore.dev>
References: <539391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539391/commits/38b6207b9eecae3af8b0e1a69c77deaeef3d30c8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espeakedit/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/espeakedit/package.nix b/pkgs/by-name/es/espeakedit/package.nix
index 13d31d066065..a0bc6e1d3b65 100644
--- a/pkgs/by-name/es/espeakedit/package.nix
+++ b/pkgs/by-name/es/espeakedit/package.nix
@@ -61,12 +61,15 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildPhase = ''
+    runHook preBuild
     make -C src
+    runHook postBuild
   '';
 
   installPhase = ''
-    mkdir -p "$out/bin"
-    cp src/espeakedit "$out/bin"
+    runHook preInstall
+    install -D src/espeakedit -t $out/bin
+    runHook postInstall
   '';
 
   meta = {
