From: "a.khasanshin" <a.khasanshin@cs.money>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] reference-update: updates pomerium library
Date: Mon, 30 Mar 2026 13:39:57 +0000
Message-ID: <505002.patch.f22923dd5cd7@nixpkgs.nixlore.dev>
In-Reply-To: <505002@nixpkgs.nixlore.dev>
References: <505002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505002/commits/f22923dd5cd76158e3c71974be72ee1c8c18f56d
X-GitHub-Login: akhasanshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...low-specification-of-external-binary.patch | 18 ++++++-------
 pkgs/by-name/po/pomerium/package.nix          | 25 ++++++-------------
 2 files changed, 14 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch b/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
index 9d433ceb6759..d2ae72bd4441 100644
--- a/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
+++ b/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
@@ -1,14 +1,14 @@
-From 640d11fae5bcf1fa8c1a54facbe168a256cacc1b Mon Sep 17 00:00:00 2001
+From c3968d3ea80dd98edba7898c7fb5e85a347cfc29 Mon Sep 17 00:00:00 2001
 From: Morgan Helton <mhelton@gmail.com>
 Date: Sun, 26 May 2024 12:17:01 -0500
 Subject: [PATCH] envoy: allow specification of external binary
 
 ---
- pkg/envoy/envoy.go | 20 ++++++++++++++++----
- 1 file changed, 16 insertions(+), 4 deletions(-)
+ pkg/envoy/envoy.go | 17 +++++++++++++----
+ 1 file changed, 13 insertions(+), 4 deletions(-)
 
 diff --git a/pkg/envoy/envoy.go b/pkg/envoy/envoy.go
-index 85c725629..4a726a44b 100644
+index 9de901004..b65a8fdc1 100644
 --- a/pkg/envoy/envoy.go
 +++ b/pkg/envoy/envoy.go
 @@ -8,9 +8,9 @@ import (
@@ -22,7 +22,7 @@ index 85c725629..4a726a44b 100644
  	"path/filepath"
  	"regexp"
  	"runtime"
-@@ -36,8 +36,17 @@ import (
+@@ -34,6 +34,11 @@ import (
  
  const (
  	configFileName = "envoy-config.yaml"
@@ -31,16 +31,12 @@ index 85c725629..4a726a44b 100644
  )
  
 +var OverrideEnvoyPath = ""
-+
-+type serverOptions struct {
-+	services string
-+	logLevel config.LogLevel
-+}
 +
  // A Server is a pomerium proxy implemented via envoy.
  type Server struct {
  	ServerOptions
-@@ -95,14 +104,17 @@ func NewServer(ctx context.Context, src config.Source, builder *envoyconfig.Buil
+@@ -91,14 +96,17 @@ func NewServer(
+ 	if err := preserveRlimitNofile(); err != nil {
  		log.Ctx(ctx).Debug().Err(err).Msg("couldn't preserve RLIMIT_NOFILE before starting Envoy")
  	}
  
diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index 15c5c90ea85a..fdd315978584 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -1,12 +1,10 @@
 {
   stdenv,
   buildGoModule,
+  buildNpmPackage,
   fetchFromGitHub,
   lib,
   envoy,
-  yarnConfigHook,
-  yarnBuildHook,
-  fetchYarnDeps,
   nodejs,
   nixosTests,
   pomerium-cli,
@@ -22,31 +20,22 @@ let
 in
 buildGoModule rec {
   pname = "pomerium";
-  version = "0.30.5";
+  version = "0.32.4";
   src = fetchFromGitHub {
     owner = "pomerium";
     repo = "pomerium";
     rev = "v${version}";
-    hash = "sha256-3SmcuLEWqsw/B10jTIG2TKGa7tyMLa/lpkD6Iq/Fm4g=";
+    hash = "sha256-XTj0ZLPRe8I3a5be0oRTxRUuT2wHnbsms7wIvLUg9ms=";
   };
 
-  vendorHash = "sha256-mOTjBH8VqsMdyW5jTIZ76bf55WnHw9XuUSh6zsBktt0=";
+  vendorHash = "sha256-EYXmeS4jtueI9FwVQdMlsYX3CSRGH9Dft0Syf88nf7o=";
 
-  ui = stdenv.mkDerivation {
+  ui = buildNpmPackage {
     pname = "pomerium-ui";
     inherit version;
     src = "${src}/ui";
-
-    offlineCache = fetchYarnDeps {
-      yarnLock = "${src}/ui/yarn.lock";
-      hash = "sha256-V2nSSMvTCK+SYmEhTbLMArIOmNs/AgB5xfhQGx3e/x8=";
-    };
-
-    nativeBuildInputs = [
-      yarnConfigHook
-      yarnBuildHook
-      nodejs
-    ];
+    npmDepsHash = "sha256-2fzINp3LBPHPJlzJnUggPWUZHrjuX9TYPD2XvioonSw=";
+    inherit nodejs;
 
     installPhase = ''
       runHook preInstall
