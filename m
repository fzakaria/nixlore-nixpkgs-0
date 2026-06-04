From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dinish: build from source
Date: Thu, 04 Jun 2026 23:08:08 +0000
Message-ID: <528161.patch.42fe9da1652d@nixpkgs.nixlore.dev>
In-Reply-To: <528161@nixpkgs.nixlore.dev>
References: <528161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528161/commits/42fe9da1652d0e8fea6cc680265214caccdf9c56
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinish/package.nix | 53 ++++++++++++++++++++++++++----
 1 file changed, 47 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/di/dinish/package.nix b/pkgs/by-name/di/dinish/package.nix
index 5fea99823b7f..2954ba42eb7b 100644
--- a/pkgs/by-name/di/dinish/package.nix
+++ b/pkgs/by-name/di/dinish/package.nix
@@ -1,23 +1,64 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
   installFonts,
+  git,
   nix-update-script,
+  python3,
+  ttfautohint,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dinish";
   version = "4.007";
 
-  src = fetchzip {
-    url = "https://github.com/playbeing/dinish/releases/download/v${finalAttrs.version}/dinish-ttf.zip";
-    stripRoot = false;
-    hash = "sha256-u/AYA9/8piZ6hz4XD3uSruOM0deeXQ5Gb0N/8rlDiP0=";
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "playbeing";
+    repo = "dinish";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3kJlE7qCLoCtSZo4s7WgxTnj+H08UbVetGlDzb8xrEw=";
+    leaveDotGit = true;
+    fetchTags = true;
   };
 
-  nativeBuildInputs = [ installFonts ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    patchShebangs tools
+    substituteInPlace Makefile \
+      --replace-fail 'build: sync_features $(OTFS) $(TTFS) $(WOFFS) $(WOFF2S) docs zips install_ofl' \
+      'build: sync_features $(OTFS) $(TTFS) $(WOFFS) $(WOFF2S) docs'
+  '';
+
+  preInstall = ''
+    rm -r ofl
+  '';
+  installPhase = ''
+    runHook preInstall
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    installFonts
+    git
+    (python3.withPackages (
+      ps: with ps; [
+        fontmake
+        gftools
+      ]
+    ))
+    ttfautohint
+  ];
+  dontUseNinjaBuild = true;
 
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
   passthru.updateScript = nix-update-script { };
 
   meta = {
