From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changelogen: prune deps before installing
Date: Wed, 21 Oct 2026 18:28:00 +0000
Message-ID: <576943.patch.cf99e6f1cc8c@nixpkgs.nixlore.dev>
In-Reply-To: <576943@nixpkgs.nixlore.dev>
References: <576943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576943/commits/cf99e6f1cc8cf8508011a026d7a18debf78c2ab1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~100mb of install size
Have to patch package.json since this fails during `npmInstallHook` otherwise
---
 pkgs/by-name/ch/changelogen/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ch/changelogen/package.nix b/pkgs/by-name/ch/changelogen/package.nix
index 4b55fa64c3ed..cdd7287e4922 100644
--- a/pkgs/by-name/ch/changelogen/package.nix
+++ b/pkgs/by-name/ch/changelogen/package.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-N6X9Wffl9WumCXvAt4y+vs3ZJY7NheK+O8BObmuIa/g=";
   };
 
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "prepack" "dont-prepack"
+  '';
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
@@ -45,6 +50,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  preInstall = ''
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+  '';
+
   dontNpmPrune = true;
 
   passthru.updateScript = nix-update-script { };
