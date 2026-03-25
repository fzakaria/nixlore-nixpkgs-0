From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openbao: 2.5.1 -> 2.5.2
Date: Wed, 25 Mar 2026 19:42:55 +0000
Message-ID: <503487.patch.5baf59028c49@nixpkgs.nixlore.dev>
In-Reply-To: <503487@nixpkgs.nixlore.dev>
References: <503487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503487/commits/5baf59028c495d792c269a5a4e6f26aa52b04941
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openbao/openbao/releases/tag/v2.5.2
(cherry picked from commit c39c277c8423007e3f02488d311d3c7c82cae557)
---
 pkgs/by-name/op/openbao/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index ad08009d295d..7fe8b2aa5d89 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   buildGoModule,
   installShellFiles,
   versionCheckHook,
@@ -15,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "openbao";
-  version = "2.5.1";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pVFsyNg9ccSFAdHb/fjeVoMBh1nKcjwcFfVBBqFalIo=";
+    hash = "sha256-fqsCQf9wFlzMWC4XV1BclWlYG649VhhZBKlGrdsbqKc=";
   };
 
-  vendorHash = "sha256-8F8HCbpk8st1o/64Y442lzzFXBnCs+mEYREYcj/s5KI=";
+  vendorHash = "sha256-0L+0U4tM7/ObNjXcSZcvIw7Y/RwYs2iRsLA2zSYmexU=";
 
   proxyVendor = true;
 
@@ -39,15 +38,6 @@ buildGoModule (finalAttrs: {
     "-X github.com/openbao/openbao/version.buildDate=1970-01-01T00:00:00Z"
   ];
 
-  patches = [
-    # Fixes interactive CLI usage that needs stty https://github.com/openbao/openbao/pull/2535
-    (fetchpatch2 {
-      name = "pr2535-fix-interactive-cli.patch";
-      url = "https://github.com/openbao/openbao/commit/e3fec111e3f6fd543c79c08f46d2256cd93f78e7.patch?full_index=1";
-      hash = "sha256-ixpWKfVT1dPAjF7RKS2tBpAr1YAqNkvf4/L7Be/C8Es=";
-    })
-  ];
-
   postConfigure = lib.optionalString withUi ''
     cp -r --no-preserve=mode ${finalAttrs.passthru.ui} http/web_ui
   '';
