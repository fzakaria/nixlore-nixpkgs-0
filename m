From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcap: 0.6.11 -> 0.9.0
Date: Mon, 18 May 2026 19:25:54 +0000
Message-ID: <521678.patch.79910cfb4e12@nixpkgs.nixlore.dev>
In-Reply-To: <521678@nixpkgs.nixlore.dev>
References: <521678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521678/commits/79910cfb4e129c324d0aa6f52e4b1eb00ad2957a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcap/ndpi_4_0.nix  | 32 -------------------
 pkgs/by-name/ne/netcap/ndpi_4_14.nix | 32 +++++++++++++++++++
 pkgs/by-name/ne/netcap/package.nix   | 47 +++++++++++++++++++++++-----
 3 files changed, 71 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/ne/netcap/ndpi_4_0.nix
 create mode 100644 pkgs/by-name/ne/netcap/ndpi_4_14.nix

diff --git a/pkgs/by-name/ne/netcap/ndpi_4_0.nix b/pkgs/by-name/ne/netcap/ndpi_4_0.nix
deleted file mode 100644
index 8f63ddcc337a..000000000000
--- a/pkgs/by-name/ne/netcap/ndpi_4_0.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  ndpi,
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  autoreconfHook,
-  autoconf,
-  automake,
-  fixDarwinDylibNames,
-}:
-
-ndpi.overrideAttrs (
-  finalAttrs: prevAttrs: {
-    version = "4.0";
-
-    src = fetchFromGitHub {
-      inherit (prevAttrs.src) owner repo;
-      tag = finalAttrs.version;
-      hash = "sha256-vWx6IVyxPJBgOkXpHdnvstvDGJbAtndFPtowpjLd32o=";
-    };
-
-    configureScript = "./autogen.sh";
-
-    nativeBuildInputs =
-      lib.remove autoreconfHook prevAttrs.nativeBuildInputs
-      ++ [
-        autoconf
-        automake
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
-  }
-)
diff --git a/pkgs/by-name/ne/netcap/ndpi_4_14.nix b/pkgs/by-name/ne/netcap/ndpi_4_14.nix
new file mode 100644
index 000000000000..73adccca7d2e
--- /dev/null
+++ b/pkgs/by-name/ne/netcap/ndpi_4_14.nix
@@ -0,0 +1,32 @@
+{
+  ndpi,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  autoreconfHook,
+  autoconf,
+  automake,
+  fixDarwinDylibNames,
+}:
+
+ndpi.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    version = "4.14";
+
+    src = fetchFromGitHub {
+      inherit (prevAttrs.src) owner repo;
+      tag = finalAttrs.version;
+      hash = "sha256-W8ZBWMQH6bRHl+fXmG3XLO37UxEnSgCVCgzfwy8N+OM=";
+    };
+
+    configureScript = "./autogen.sh";
+
+    nativeBuildInputs =
+      lib.remove autoreconfHook prevAttrs.nativeBuildInputs
+      ++ [
+        autoconf
+        automake
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+  }
+)
diff --git a/pkgs/by-name/ne/netcap/package.nix b/pkgs/by-name/ne/netcap/package.nix
index 92768c3334e3..5cd67f88757d 100644
--- a/pkgs/by-name/ne/netcap/package.nix
+++ b/pkgs/by-name/ne/netcap/package.nix
@@ -8,32 +8,63 @@
   libprotoident,
   libflowmanager,
   libtrace,
+  ndpi,
+  pkg-config,
+  protobuf,
+  protoc-gen-go,
+  yara-x,
   versionCheckHook,
   nix-update-script,
 }:
 let
-  ndpi = callPackage ./ndpi_4_0.nix { };
+  ndpi_4_14 = callPackage ./ndpi_4_14.nix { };
 in
 buildGoModule (finalAttrs: {
   pname = "netcap";
-  version = "0.6.11";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "dreadl0ck";
     repo = "netcap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SCBKOIC/s+rfrVWmryp9EBp7ARpZZcxymsnZWtEHrhk=";
+    hash = "sha256-hk0aPU+pQ+A90GvlFhCRpj4hRiFOcpcP64xznh50Kts=";
   };
 
-  vendorHash = "sha256-MvHrJLhcFA0fEgK+YT0rwI6wIwTGMcLWQt6AYkx1eZM=";
+  vendorHash = "sha256-DLjSeSXwA4zPVg3ISPqEHTihIp9uVu7dXv9bTSepsaI=";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    protoc-gen-go
+  ];
+
+  postPatch = ''
+    rm go.work go.work.sum
+  '';
+
+  preBuild = ''
+    # satisfiy go:embed
+    mkdir -p cmd/capture/webui/frontend/dist
+    touch cmd/capture/webui/frontend/dist/index.html
+
+    # generate protobuf types
+    # we need to patch the proto file to have a valid go_package
+    substituteInPlace netcap.proto --replace-fail 'option go_package = "types";' 'option go_package = "github.com/dreadl0ck/netcap/types";'
+    protoc --go_out=. --go_opt=paths=source_relative netcap.proto
+    mv netcap.pb.go types/
+
+    # Patch types to replace calling String() (panics) with string literal
+    find types -name "*.go" -exec sed -i 's/Type_NC_\([A-Za-z0-9_]*\).String()/"NC_\1"/g' {} +
+  '';
 
   subPackages = [ "cmd" ];
 
   buildInputs = [
     libpcap
+    yara-x
   ]
   ++ lib.optionals withDpi [
-    ndpi
+    ndpi_4_14
     libprotoident
     libflowmanager
     libtrace
@@ -50,14 +81,14 @@ buildGoModule (finalAttrs: {
 
   env = lib.optionalAttrs withDpi {
     CGO_LDFLAGS = toString [
-      "-L${ndpi}/lib"
+      "-L${ndpi_4_14}/lib"
       "-lndpi"
       "-L${libprotoident}/lib"
-      "-lndpi"
+      "-lprotoident"
     ];
 
     CGO_CFLAGS = toString [
-      "-I${ndpi}/include"
+      "-I${ndpi_4_14}/include"
       "-I${libprotoident}/include"
     ];
   };
