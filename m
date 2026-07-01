From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/customisation: add overrideVariant
Date: Wed, 01 Jul 2026 14:53:24 +0000
Message-ID: <537454.patch.5f8af0337d65@nixpkgs.nixlore.dev>
In-Reply-To: <537454@nixpkgs.nixlore.dev>
References: <537454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537454/commits/5f8af0337d659489112553d57f6ed0926019d7a9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `lib.customisation.overrideVariant` to facilitate the `by-name`
package migration (RFC 140) for package variants (e.g., `-gui`, `-minimal`).

This helper abstracts the passthrough pattern `removeAttrs args (excludeArgs ++ [ "lib" ])`,
allowing variant packages to be trivially migrated to the `pkgs/by-name`
directory without breaking downstream users' ability to chain `.override`
calls or forcing contributors to write excessive boilerplate.

Ref: #537188

Assisted-by: Gemini Pro 3.5
---
 lib/customisation.nix | 44 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9bb7e01d8f13..15be5bbe634c 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -215,6 +215,50 @@ rec {
     else
       mirrorArgs f';
 
+  /**
+      Overrides a base package with specific attributes, while cleanly passing
+      through any additional arguments provided by `callPackage`.
+
+      This is specifically designed to facilitate the `by-name` migration for
+      package variants (e.g., migrating `package-gui` without losing the
+      user's ability to chain `.override` calls).
+
+      # Inputs
+
+      `basePackage`
+
+      : 1\. Function argument (The base derivation to override)
+
+      `excludeArgs`
+
+      : 2\. Function argument (A list of argument strings to remove from the passthrough)
+
+      `variantOverrides`
+
+      : 3\. Function argument (The attributes to override)
+
+      `variantArgs`
+
+      : 4\. Function argument (The arguments passed to the variant by `callPackage`)
+
+      # Type
+
+      ```
+      overrideVariant :: Derivation -> [String] -> AttrSet -> AttrSet -> Derivation
+      ```
+  */
+  overrideVariant =
+    {
+      basePackage,
+      variantOverrides,
+      variantArgs,
+      # Dynamically find the injected argument name by matching derivation paths
+      excludeArgs ? filter (
+        k: (isDerivation variantArgs.${k}) && variantArgs.${k}.drvPath == basePackage.drvPath
+      ) (attrNames variantArgs),
+    }:
+    basePackage.override (variantOverrides // removeAttrs variantArgs (excludeArgs ++ [ "lib" ]));
+
   /**
     Call the package function in the file `fn` with the required
     arguments automatically.  The function is called with the
