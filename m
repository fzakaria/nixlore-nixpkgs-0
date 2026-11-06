From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alist: 3.63.0 -> 3.66.0; remove meta.broken and meta.knownVulnerabilities
Date: Fri, 06 Nov 2026 19:07:27 +0000
Message-ID: <584126.patch.d308006f5d60@nixpkgs.nixlore.dev>
In-Reply-To: <584126@nixpkgs.nixlore.dev>
References: <584126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584126/commits/d308006f5d601e6482a7298bf363867b305a39a6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alist/package.nix | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index f4bb33e89fd8..1e58f9911e50 100644
--- a/pkgs/by-name/al/alist/package.nix
+++ b/pkgs/by-name/al/alist/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   fetchFromGitHub,
   fetchzip,
-  fuse,
   stdenv,
   installShellFiles,
   versionCheckHook,
@@ -11,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "alist";
-  version = "3.63.0";
+  version = "3.66.0";
 
   src = fetchFromGitHub {
     owner = "AlistGo";
     repo = "alist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G3guBu+SRIF8a4OZzPvnu2Ri1N7VRst4LB/WCykmH58=";
+    hash = "sha256-uvK9UTqutExpD7QI4Ey0OxhbIkRtN1hVhfqDO7MWnOg=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -38,12 +37,13 @@ buildGoModule (finalAttrs: {
   '';
 
   proxyVendor = true;
-  vendorHash = "sha256-oHuNsTfP216Kd46TNF8oUDGgoABq1NtPiPN1srOFJzE=";
-
-  buildInputs = [ fuse ];
+  vendorHash = "sha256-czFr9FPlE/m0KS8AiqVlj9uNIzxk1KHnKXbMiQxXMJI=";
 
   tags = [ "jsoniter" ];
 
+  # internal/fuse (cgofuse) is unused and would otherwise be compiled
+  subPackages = [ "." ];
+
   ldflags = [
     "-s"
     "-w"
@@ -95,16 +95,23 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = lib.getExe (callPackage ./update.nix { });
-    webVersion = "3.63.0";
+    webVersion = "3.66.0";
     web = fetchzip {
       url = "https://github.com/AlistGo/alist-web/releases/download/${finalAttrs.passthru.webVersion}/dist.tar.gz";
-      hash = "sha256-uWktKQU9EYPXj88Wj8LbRbuIPqW2u3EBQ5MM82wawtM=";
+      hash = "sha256-SO5jjzzulDg7hGc1agGzUl+XnqAQ+U10Bfvzk8E4m0E=";
     };
   };
 
   meta = {
-    broken = true; # stuck on fuse2
     description = "File list/WebDAV program that supports multiple storages";
+    longDescription = ''
+      A file list program written in Go that serves files from many storage backends
+      (cloud drives, object storage, FTP/SFTP/SMB, and more) through a web interface,
+      WebDAV, and direct links. The web frontend is bundled from alist-web.
+
+      Note: Alist was acquired by Bugotech, a company distrusted by parts of the community.
+      Some drivers use the questionable API server alist.nn.ci for account creation.
+    '';
     homepage = "https://github.com/AlistGo/alist";
     changelog = "https://github.com/AlistGo/alist/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
@@ -112,10 +119,6 @@ buildGoModule (finalAttrs: {
       # alist-web
       mit
     ];
-    knownVulnerabilities = [
-      "Alist was acquired by Bugotech, a company distrusted by the community"
-      "Uses a questionable API server alist.nn.ci for account creation for certain drivers"
-    ];
     maintainers = with lib.maintainers; [ moraxyc ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
