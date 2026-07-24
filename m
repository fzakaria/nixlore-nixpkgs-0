From: "Kanashimia" <chad@redpilled.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: install webui to webui.zip instead of webui.tar.gz
Date: Fri, 24 Jul 2026 16:19:50 +0000
Message-ID: <545282.patch.c0d2154cccd1@nixpkgs.nixlore.dev>
In-Reply-To: <545282@nixpkgs.nixlore.dev>
References: <545282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545282/commits/c0d2154cccd12b38e08f149a4a72c5e69f371244
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stalwart only knows about zip...
Was an original commit slop?

Resource error (resource.error) {
  causedBy = "crates/common/src/manager/application.rs:253",
  reason = "invalid Zip archive: Could not find EOCD",
  url = "file:///nix/store/h5c2hza661m829v1jin9qszyy74mqq02-webui-1.0.4/webui.tar.gz",
  details = "Failed to decompress application bundle"
}
---
 pkgs/by-name/st/stalwart_0_16/webui.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
index a2b436b14f53..5b0fc58e41a3 100644
--- a/pkgs/by-name/st/stalwart_0_16/webui.nix
+++ b/pkgs/by-name/st/stalwart_0_16/webui.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildNpmPackage,
-  gnutar,
+  zip,
   stalwart_0_16,
   fetchFromGitHub,
   nix-update-script,
@@ -27,7 +27,7 @@ buildNpmPackage (finalAttrs: {
     VITE_OAUTH_CLIENT_ID = "stalwart-webui";
   };
 
-  nativeBuildInputs = [ gnutar ];
+  nativeBuildInputs = [ zip ];
   preBuild = ''
     rm .env.development
   '';
@@ -42,7 +42,9 @@ buildNpmPackage (finalAttrs: {
   installPhase = ''
     runHook preInstall
     mkdir -p $out
-    tar -czvf $out/webui.tar.gz dist
+    cd dist
+    zip -r $out/webui.zip *
+    cd ..
     runHook postInstall
   '';
 
