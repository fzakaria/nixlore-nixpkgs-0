From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config: add stub `allowDeprecatedx86_64Darwin` option
Date: Tue, 24 Feb 2026 10:57:09 +0000
Message-ID: <493621.patch.232c4aa82ecd@nixpkgs.nixlore.dev>
In-Reply-To: <493621@nixpkgs.nixlore.dev>
References: <493621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493621/commits/232c4aa82ecd0e721a872c629626b681ed7963ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec070a136c63a28dbb607c0aca3e2bfeee231df6)
---
 ci/eval/outpaths.nix      |  3 +++
 pkgs/top-level/config.nix | 17 +++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
index 9abe08e1b165..cd26b75ec493 100755
--- a/ci/eval/outpaths.nix
+++ b/ci/eval/outpaths.nix
@@ -33,6 +33,9 @@ let
             allowVariants = !attrNamesOnly;
             checkMeta = true;
 
+            # Silence the `x86_64-darwin` deprecation warning.
+            allowDeprecatedx86_64Darwin = true;
+
             handleEvalIssue =
               reason: errormsg:
               let
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index c8e8a3f58590..a240a8294078 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -366,6 +366,23 @@ let
         Please read https://www.visualstudio.com/license-terms/mt644918/ and enable this config if you accept.
       '';
     };
+
+    allowDeprecatedx86_64Darwin = mkOption {
+      # `force` does nothing; it’s reserved for forward compatibility
+      # with 26.11. We hide it from the documentation to avoid a
+      # footgun, as it will make the error in 26.11 less useful.
+      type = types.either types.bool (types.enum [ "force" ]) // {
+        inherit (types.bool) description descriptionClass;
+      };
+      default = false;
+      description = ''
+        Silence the warning for the upcoming deprecation of the
+        `x86_64-darwin` platform in Nixpkgs 26.11.
+
+        This does nothing in 25.11, and is provided there for forward
+        compatibility of configurations with 26.05.
+      '';
+    };
   };
 
 in
