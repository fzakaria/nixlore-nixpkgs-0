From: "Juliapixel" <git@juliapixel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] broadcast-box: 0-unstable-2025-06-04 -> 2.0.2
Date: Fri, 10 Jul 2026 01:04:06 +0000
Message-ID: <540165.patch.c412dde619fd@nixpkgs.nixlore.dev>
In-Reply-To: <540165@nixpkgs.nixlore.dev>
References: <540165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540165/commits/c412dde619fd4a7755e49612a0368aa5a9a229a7
X-GitHub-Login: Juliapixel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broadcast-box/allow-no-env.patch | 13 -------------
 pkgs/by-name/br/broadcast-box/package.nix        | 15 +++++++--------
 2 files changed, 7 insertions(+), 21 deletions(-)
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
index a176bb35c510..9ea5f5732b47 100644
--- a/pkgs/by-name/br/broadcast-box/package.nix
+++ b/pkgs/by-name/br/broadcast-box/package.nix
@@ -7,20 +7,20 @@
 }:
 let
   name = "broadcast-box";
-  version = "0-unstable-2025-06-04";
+  version = "2.0.2-unstable-2026-06-25";
 
   src = fetchFromGitHub {
     repo = "broadcast-box";
     owner = "Glimesh";
-    rev = "a091f147f750759084a2c9d25a12e815e2feebf8";
-    hash = "sha256-Evhye+DYtFM/VjxqmhH5kU32khvEFUxTUgH9DXytIbo=";
+    rev = "97db1f64d247478571d6500aaab72a7a997b4c75";
+    hash = "sha256-QFGInrjPWsIXaFJjQkHZcERAPA8VsKZV4wsLl0scDbc=";
   };
 
   frontend = buildNpmPackage {
     inherit version;
     pname = "${name}-web";
     src = "${src}/web";
-    npmDepsHash = "sha256-e1cCezmF20Q6JEXwPb1asRSXuC/GGaR+ImvrTabLl5c=";
+    npmDepsHash = "sha256-lvW8iyfGprhaegWEXqfwYzPKeieVJ/6O/ka9H5R5a0Y=";
     preBuild = ''
       # The VITE_API_PATH environment variable is needed
       cp "${src}/.env.production" ../
@@ -34,12 +34,11 @@ in
 buildGoModule {
   inherit version src frontend;
   pname = name;
-  vendorHash = "sha256-Jpee7UmG9AB9SOoTv2fPP2l5BmkDPPdciGFu9Naq9h8=";
+  vendorHash = "sha256-NQoDxuuYsIvUGf2W+bShEhgCrWrliz45c8+v48tHKp0=";
   proxyVendor = true; # fixes darwin/linux hash mismatch
 
-  patches = [ ./allow-no-env.patch ];
   postPatch = ''
-    substituteInPlace main.go \
+    substituteInPlace internal/environment/environment.go \
       --replace-fail './web/build' '${placeholder "out"}/share'
   '';
 
@@ -47,7 +46,7 @@ buildGoModule {
     runHook preInstall
 
     mkdir -p $out/share
-    cp -r $frontend/build/* $out/share
+    ln -s $frontend/build/* $out/share
 
     install -Dm755 $GOPATH/bin/broadcast-box -t $out/bin
 
