From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: enable structuredAttrs by default
Date: Thu, 29 Oct 2026 11:37:06 +0000
Message-ID: <580477.patch.6f9951448977@nixpkgs.nixlore.dev>
In-Reply-To: <580477@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477/commits/6f99514489774ef2ac6815e4c21e36f883a9d803
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 92f0f81adc0a..234ba67a9d35 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -61,6 +61,8 @@ lib.extendMkDerivation {
       # that won't run within the sandbox.
       buildTestBinaries ? false,
 
+      __structuredAttrs ? true,
+
       ...
     }@args:
     {
@@ -403,6 +405,7 @@ lib.extendMkDerivation {
         '';
 
       strictDeps = true;
+      inherit __structuredAttrs;
 
       inherit allowGoReference;
       disallowedReferences = lib.optional (!finalAttrs.allowGoReference) go;
