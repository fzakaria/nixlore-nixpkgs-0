From: "Juliapixel" <git@juliapixel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] broadcast-box: 0-unstable-2025-06-04 -> 2.1.1
Date: Mon, 16 Nov 2026 05:21:44 +0000
Message-ID: <588901.patch.bb7a462c6c6f@nixpkgs.nixlore.dev>
In-Reply-To: <588901@nixpkgs.nixlore.dev>
References: <588901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588901/commits/bb7a462c6c6fe250aa2051cd560826e84cfdf879
X-GitHub-Login: Juliapixel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../br/broadcast-box/allow-no-env.patch       | 13 -----
 pkgs/by-name/br/broadcast-box/package.nix     | 55 ++++++++++---------
 2 files changed, 29 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/br/broadcast-box/allow-no-env.patch

diff --git a/pkgs/by-name/br/broadcast-box/allow-no-env.patch b/pkgs/by-name/br/broadcast-box/allow-no-env.patch
deleted file mode 100644
index cad4bbf5ff21..000000000000
--- a/pkgs/by-name/br/broadcast-box/allow-no-env.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/main.go b/main.go
-index 1814da0..2befc13 100644
---- a/main.go
-+++ b/main.go
-@@ -175,6 +175,8 @@ func main() {
- 		if os.Getenv("APP_ENV") == "development" {
- 			log.Println("Loading `" + envFileDev + "`")
- 			return godotenv.Load(envFileDev)
-+		} else if os.Getenv("APP_ENV") == "nixos" {
-+			return nil
- 		} else {
- 			if _, err := os.Stat("./web/build"); os.IsNotExist(err) {
- 				return noBuildDirectoryErr
diff --git a/pkgs/by-name/br/broadcast-box/package.nix b/pkgs/by-name/br/broadcast-box/package.nix
index 41ce9ee5fb02..79d9026584de 100644
--- a/pkgs/by-name/br/broadcast-box/package.nix
+++ b/pkgs/by-name/br/broadcast-box/package.nix
@@ -6,40 +6,43 @@
   buildGoModule,
 }:
 let
-  name = "broadcast-box";
-  version = "0-unstable-2025-06-04";
+  pname = "broadcast-box";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     repo = "broadcast-box";
     owner = "Glimesh";
-    rev = "a091f147f750759084a2c9d25a12e815e2feebf8";
-    hash = "sha256-Evhye+DYtFM/VjxqmhH5kU32khvEFUxTUgH9DXytIbo=";
+    tag = "v${version}";
+    hash = "sha256-7SseHl5ii1kE5PYYal8ZIbP6tJeZjMwP063Ia/++u1E=";
   };
 
-  frontend = buildNpmPackage {
-    inherit version;
-    pname = "${name}-web";
-    src = "${src}/web";
-    npmDepsHash = "sha256-e1cCezmF20Q6JEXwPb1asRSXuC/GGaR+ImvrTabLl5c=";
-    preBuild = ''
-      # The VITE_API_PATH environment variable is needed
-      cp "${src}/.env.production" ../
-    '';
-    installPhase = ''
-      mkdir -p $out
-      cp -r build $out
-    '';
-  };
+  mkFrontend =
+    finalAttrs:
+    buildNpmPackage {
+      inherit (finalAttrs) version;
+      pname = "${finalAttrs.pname}-web";
+      src = "${finalAttrs.src}/web";
+      npmDepsHash = "sha256-eDbq/jhbPq98TmfYuh6rBid+HG7NxkPVufWC7YFtcKo=";
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -r build $out
+
+        runHook postInstall
+      '';
+    };
 in
-buildGoModule {
-  inherit version src frontend;
-  pname = name;
-  vendorHash = "sha256-Jpee7UmG9AB9SOoTv2fPP2l5BmkDPPdciGFu9Naq9h8=";
+buildGoModule (finalAttrs: {
+  inherit pname version src;
+  vendorHash = "sha256-0LyylgNtAD/HT/ojhyI2eo5e8G4+4BU1jO4zXkohAIs=";
   proxyVendor = true; # fixes darwin/linux hash mismatch
 
-  patches = [ ./allow-no-env.patch ];
+  frontend = mkFrontend finalAttrs;
+
   postPatch = ''
-    substituteInPlace main.go \
+    substituteInPlace internal/environment/environment.go \
       --replace-fail './web/build' '${placeholder "out"}/share'
   '';
 
@@ -47,7 +50,7 @@ buildGoModule {
     runHook preInstall
 
     mkdir -p $out/share
-    cp -r $frontend/build/* $out/share
+    ln -s $frontend/build/* $out/share
 
     install -Dm755 $GOPATH/bin/broadcast-box -t $out/bin
 
@@ -69,4 +72,4 @@ buildGoModule {
     platforms = lib.platforms.unix;
     mainProgram = "broadcast-box";
   };
-}
+})
