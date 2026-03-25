From: "agrimault-dinum" <alexandre.grimault.ext@numerique.gouv.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openbao: fix interactive cli missing stty
Date: Wed, 25 Mar 2026 19:42:53 +0000
Message-ID: <503487.patch.ef5214d72d4a@nixpkgs.nixlore.dev>
In-Reply-To: <503487@nixpkgs.nixlore.dev>
References: <503487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503487/commits/ef5214d72d4a246d0076ba4ae184dd69c01afa44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openbao/openbao/pull/2535
(cherry picked from commit c26db9abb1123a06b4c7e7151150372428e811a0)
---
 pkgs/by-name/op/openbao/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index 1b71385e52ca..19d1620d1daf 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   buildGoModule,
   installShellFiles,
   versionCheckHook,
@@ -23,7 +24,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-pVFsyNg9ccSFAdHb/fjeVoMBh1nKcjwcFfVBBqFalIo=";
   };
 
-  vendorHash = "sha256-lfabvwO+p54SREvpCZdw5z/QMLDZqaf1UZTXWGm6sdg=";
+  vendorHash = "sha256-8F8HCbpk8st1o/64Y442lzzFXBnCs+mEYREYcj/s5KI=";
 
   proxyVendor = true;
 
@@ -38,6 +39,15 @@ buildGoModule (finalAttrs: {
     "-X github.com/openbao/openbao/version.buildDate=1970-01-01T00:00:00Z"
   ];
 
+  patches = [
+    # Fixes interactive CLI usage that needs stty https://github.com/openbao/openbao/pull/2535
+    (fetchpatch2 {
+      name = "pr2535-fix-interactive-cli.patch";
+      url = "https://github.com/openbao/openbao/commit/e3fec111e3f6fd543c79c08f46d2256cd93f78e7.patch";
+      hash = "sha256-Q/hmJj+JbpWjDhXp+p2qjlAMSUVP279Ca7ihh/9khOQ=";
+    })
+  ];
+
   postConfigure = lib.optionalString withUi ''
     cp -r --no-preserve=mode ${finalAttrs.passthru.ui} http/web_ui
   '';
