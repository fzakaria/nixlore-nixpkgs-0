From: "Darragh Elliott" <me@delliott.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gokapi: build more consistent with upstream now their build steps do not touch the internet, we can do this
Date: Wed, 03 Jun 2026 10:36:01 +0000
Message-ID: <527509.patch.af93b497cd48@nixpkgs.nixlore.dev>
In-Reply-To: <527509@nixpkgs.nixlore.dev>
References: <527509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527509/commits/af93b497cd48a48446169ffacdb59921b99f208f
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should ease maintenance

Solves https://github.com/NixOS/nixpkgs/issues/512879
---
 pkgs/by-name/go/gokapi/package.nix | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
index 689de8190e4c..1c2ac8fdcbc1 100644
--- a/pkgs/by-name/go/gokapi/package.nix
+++ b/pkgs/by-name/go/gokapi/package.nix
@@ -22,23 +22,8 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
-  patches = [ ];
-
-  # This is the go generate is ran in the upstream builder, but we have to run the components separately for things to work.
   preBuild = ''
-    # Some steps expect GOROOT to be set.
-    export GOROOT="$(go env GOROOT)"
-    # Go generate runs from this working dir upstream
-    cd ./cmd/gokapi/
-    go run ../../build/go-generate/updateVersionNumbers.go
-    # Tries to download "golang.org/x/exp/slices", and fails
-    # go run ../../build/go-generate/updateProtectedUrls.go
-    go run ../../build/go-generate/buildWasm.go
-    go run ../../build/go-generate/copyStaticFiles.go
-    # Attempts to download program to minify content, and fails
-    # go run ../../build/go-generate/minifyStaticContent.go
-    go run ../../build/go-generate/updateApiRouting.go
-    cd ../..
+    go generate ./...
   '';
 
   subPackages = [
