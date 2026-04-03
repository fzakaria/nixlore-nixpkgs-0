From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gzdoom: use cmakeBool in cmakeFlags
Date: Fri, 03 Apr 2026 00:36:44 +0000
Message-ID: <506172.patch.533d9cd348e4@nixpkgs.nixlore.dev>
In-Reply-To: <506172@nixpkgs.nixlore.dev>
References: <506172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506172/commits/533d9cd348e4776e66a51ee6627adce5cac6cb8e
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gzdoom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
index d91f7c34de20..31a9f5a3476a 100644
--- a/pkgs/by-name/gz/gzdoom/package.nix
+++ b/pkgs/by-name/gz/gzdoom/package.nix
@@ -76,10 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
   # Apple dropped GL support
   # Shader's loading will throw an error while linking
   cmakeFlags = [
-    "-DDYN_GTK=OFF"
-    "-DDYN_OPENAL=OFF"
+    (lib.cmakeBool "DYN_GTK" false)
+    (lib.cmakeBool "DYN_OPENAL" false)
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DHAVE_GLES2=OFF" ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ (lib.cmakeBool "HAVE_GLES2" false) ];
 
   desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
     (makeDesktopItem {
