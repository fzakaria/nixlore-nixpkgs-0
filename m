From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] config: add stub `allowDeprecatedx86_64Darwin` option
Date: Mon, 23 Feb 2026 15:07:58 +0000
Message-ID: <493357.patch.ec070a136c63@nixpkgs.nixlore.dev>
In-Reply-To: <493357@nixpkgs.nixlore.dev>
References: <493357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493357/commits/ec070a136c63a28dbb607c0aca3e2bfeee231df6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index e58ef07ca41f..80d56c112e18 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -431,6 +431,23 @@ let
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
