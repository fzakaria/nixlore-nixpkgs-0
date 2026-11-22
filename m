From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stump: 0.1.11 -> 0.1.14
Date: Sun, 22 Nov 2026 15:37:17 +0000
Message-ID: <591767.patch.dbc4f939e63b@nixpkgs.nixlore.dev>
In-Reply-To: <591767@nixpkgs.nixlore.dev>
References: <591767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591767/commits/dbc4f939e63bc5ea29adbbc6b1f8538a8495bf5d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stump/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index 51eef635cd05..393b223b271f 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -19,25 +19,27 @@
   sqlite,
   nix-update-script,
   writableTmpDirAsHomeHook,
+  zstd,
 }:
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stump";
-  version = "0.1.11";
+  version = "0.1.14";
 
   src = fetchFromGitHub {
     owner = "stumpapp";
     repo = "stump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-izz5ijAvSuqCjSBQarVV+XtkTcSt2VYgYSIIvXqXnms=";
+    hash = "sha256-EkQId7cnqG0LGntwy8rEbrkPfqduGbD9VqlhGWsLuwk=";
   };
 
-  frontend = stdenv.mkDerivation (_: {
+  frontend = stdenv.mkDerivation {
     pname = "stump-frontend";
     inherit (finalAttrs) src version;
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = finalAttrs.src + "/yarn.lock";
-      hash = "sha256-yz+Ersi1fJdUUpi1ulTFxzpSIEU7o/ivKnL3+ICAotk=";
+      hash = "sha256-a48gfef+LHb/KW1cV8qTKjMwva3v18Oz7fiRhzoq+QI=";
     };
 
     nativeBuildInputs = [
@@ -58,11 +60,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installPhase = ''
       mv ./apps/web/dist $out
     '';
-  });
+  };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-434ffJRKlD9iL01v1dQmLatrtfpgDtxVdsryDNmlICg=";
+  cargoHash = "sha256-Ht7dueO7J7TAnMZnK0P36oDBlJYiTpKfJixq4ptCXJw=";
 
   cargoBuildFlags = [
     "--package"
@@ -90,6 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk3
     sqlite
     webkitgtk_4_1
+    zstd
   ];
 
   postInstall = ''
