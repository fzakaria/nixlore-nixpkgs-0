From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepresence2: 2.31.2 -> 2.33.0
Date: Mon, 09 Nov 2026 16:31:16 +0000
Message-ID: <585560.patch.c689169cefa1@nixpkgs.nixlore.dev>
In-Reply-To: <585560@nixpkgs.nixlore.dev>
References: <585560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585560/commits/c689169cefa17a9db4b481926c8de9356c4e64bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepresence2/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
index ef249c7a4088..27b16ccbf996 100644
--- a/pkgs/by-name/te/telepresence2/package.nix
+++ b/pkgs/by-name/te/telepresence2/package.nix
@@ -22,7 +22,7 @@ let
 in
 buildGoModule rec {
   pname = "telepresence2";
-  version = "2.31.2";
+  version = "2.33.0";
 
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ buildGoModule rec {
     owner = "telepresenceio";
     repo = "telepresence";
     rev = "v${version}";
-    hash = "sha256-7COG0LwInqoX9a1SwJyXcF+ptGCKTYJz6wP9uN/CKZo=";
+    hash = "sha256-P9Sblsega7DIPCQFE9+3yUvyEVaQv+GWPhTtg/Vojik=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ buildGoModule rec {
   ];
 
   # the fuseftp file system is linked into the binary and requires CGO (libfuse)
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.31.2/build-aux/main.mk#L38-L43
+  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.0/build-aux/main.mk#L38-L43
   buildInputs = [
     # cgofuse uses the fuse2 header locations on darwin
     (if stdenv.hostPlatform.isDarwin then (macfuse-stubs.override { isFuse3 = false; }) else fuse3)
@@ -53,15 +53,15 @@ buildGoModule rec {
     cp ${k8sDefsJson} charts/telepresence-oss/k8s-defs.json
   '';
 
-  vendorHash = "sha256-5kqdZS5+1cp+DXb/zi4Yc7A38yZPZaOUvOccPKYjP98=";
+  vendorHash = "sha256-2XIp3+mHqrt8+BRmEx+4O+wF6NHuxQBfyrRxBEeGTcA=";
 
   # required for the encoding/json/v2 and encoding/json/jsontext imports,
   # which are still experimental in Go 1.26
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.31.2/build-aux/main.mk#L33
+  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.0/build-aux/main.mk#L33
   env.GOEXPERIMENT = "jsonv2";
 
   # ldflags copied from Makefile
-  # ref: https://github.com/telepresenceio/telepresence/blob/v2.31.2/build-aux/main.mk#L240-L243
+  # ref: https://github.com/telepresenceio/telepresence/blob/v2.33.0/build-aux/main.mk#L240-L243
   ldflags = [
     "-s"
     "-w"
