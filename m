From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serve: prune deps before installation
Date: Wed, 21 Oct 2026 19:04:33 +0000
Message-ID: <576956.patch.073c91a3cde2@nixpkgs.nixlore.dev>
In-Reply-To: <576956@nixpkgs.nixlore.dev>
References: <576956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576956/commits/073c91a3cde20c202c870b8458dcb9fd79937164
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~140mb of installation size
---
 pkgs/by-name/se/serve/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
index 361608fe2729..d939c608a839 100644
--- a/pkgs/by-name/se/serve/package.nix
+++ b/pkgs/by-name/se/serve/package.nix
@@ -17,6 +17,12 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-lM04fuzgcLHz8/Jf4wJVYXveFcO6sFyJ9PQAcpweyjk=";
   };
 
+  # This fails during `npmInstallHook` without patching
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "prepare" "dont-prepare"
+  '';
+
   npmDeps = null;
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
@@ -28,11 +34,19 @@ buildNpmPackage (finalAttrs: {
   nativeBuildInputs = [ pnpm_10 ];
   npmConfigHook = pnpmConfigHook;
 
-  dontNpmBuild = true;
+  npmBuildScript = "compile";
+  dontNpmBuild = false;
 
-  # takes too long to finish
+  # Use pnpm to prune deps instead
   dontNpmPrune = true;
 
+  preInstall = ''
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+  '';
+
   meta = {
     description = "Static file serving and directory listing";
     homepage = "https://github.com/vercel/serve";
