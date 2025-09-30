From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: fix the buildEnv if extensionName is not present for an extension
Date: Tue, 30 Sep 2025 08:19:04 +0000
Message-ID: <447422.patch.ea0d01d2ace1@nixpkgs.nixlore.dev>
In-Reply-To: <447422@nixpkgs.nixlore.dev>
References: <447422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447422/commits/ea0d01d2ace1849c0ab77339e9b1e47760f18c67
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 34ace067ea6c..40b32edd39d8 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -106,7 +106,7 @@ let
               }
             ) [ ] allExtensionFunctions;
 
-            getExtName = ext: ext.extensionName;
+            getExtName = ext: ext.extensionName or ext.pname;
 
             # Recursively get a list of all internal dependencies
             # for a list of extensions.
