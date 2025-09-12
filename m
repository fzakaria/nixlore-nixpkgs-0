From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: set CC env variable in wrapper
Date: Fri, 12 Sep 2025 13:11:39 +0000
Message-ID: <442368.patch.bbb92476e449@nixpkgs.nixlore.dev>
In-Reply-To: <442368@nixpkgs.nixlore.dev>
References: <442368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442368/commits/bbb92476e44972e31f3d6f9ee0317052564031d9
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wraps the `go` compiler with an overrideable `CC` environment variable,
pointing to `${stdenv.cc}/bin/cc`. This is useful to make the `go`
compiler work outside the stdenv environment out of the box.
---
 pkgs/development/compilers/go/1.24.nix | 6 +++++-
 pkgs/development/compilers/go/1.25.nix | 5 ++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
index 3513bd317ba1..7f16d059985a 100644
--- a/pkgs/development/compilers/go/1.24.nix
+++ b/pkgs/development/compilers/go/1.24.nix
@@ -12,6 +12,7 @@
   testers,
   skopeo,
   buildGo124Module,
+  makeWrapper,
 }:
 
 let
@@ -40,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
     ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
   depsBuildTarget = lib.optional isCross targetCC;
 
   depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads.package;
@@ -137,7 +140,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/go
     cp -a bin pkg src lib misc api doc go.env VERSION $out/share/go
     mkdir -p $out/bin
-    ln -s $out/share/go/bin/* $out/bin
+    makeWrapper $out/share/go/bin/go $out/bin/go --set-default CC ${targetPackages.stdenv.cc}/bin/cc
+    ln -s $out/share/go/bin/gofmt $out/bin/gofmt
     runHook postInstall
   '';
 
diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index e0009073167e..b25855da28e6 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -13,6 +13,7 @@
   testers,
   skopeo,
   buildGo125Module,
+  makeWrapper,
 }:
 
 let
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     [ ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
     ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
+  nativeBuildInputs = [ makeWrapper ];
 
   depsTargetTargetPropagated = lib.optionals stdenv.targetPlatform.isDarwin [
     apple-sdk_12
@@ -142,7 +144,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/go
     cp -a bin pkg src lib misc api doc go.env VERSION $out/share/go
     mkdir -p $out/bin
-    ln -s $out/share/go/bin/* $out/bin
+    makeWrapper $out/share/go/bin/go $out/bin/go --set-default CC ${targetPackages.stdenv.cc}/bin/cc
+    ln -s $out/share/go/bin/gofmt $out/bin/gofmt
     runHook postInstall
   '';
 
