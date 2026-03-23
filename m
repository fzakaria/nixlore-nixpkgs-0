From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-generator-cli: use toFile instead of passAsFile
Date: Mon, 23 Mar 2026 16:13:07 +0000
Message-ID: <502700.patch.d7c467767253@nixpkgs.nixlore.dev>
In-Reply-To: <502700@nixpkgs.nixlore.dev>
References: <502700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502700/commits/d7c46776725383827295844e6ffd9f2c85c0aad9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed when __structuredAttrs is enabled.
---
 pkgs/by-name/op/openapi-generator-cli/example.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/example.nix b/pkgs/by-name/op/openapi-generator-cli/example.nix
index fd30077713c6..df085b9338d9 100644
--- a/pkgs/by-name/op/openapi-generator-cli/example.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/example.nix
@@ -11,11 +11,12 @@ runCommand "openapi-generator-cli-test"
       url = "https://raw.githubusercontent.com/OAI/OpenAPI-Specification/14c0908becbccd78252be49bd92be8c53cd2b9e3/examples/v3.0/petstore.yaml";
       hash = "sha256-q2D1naR41KwxLNn6vMbL0G+Pl1q4oaDCApsqQfZf7dU=";
     };
-    config = builtins.toJSON {
-      elmVersion = "0.19";
-      elmPrefixCustomTypeVariants = false;
-    };
-    passAsFile = [ "config" ];
+    config = builtins.toFile "config.json" (
+      builtins.toJSON {
+        elmVersion = "0.19";
+        elmPrefixCustomTypeVariants = false;
+      }
+    );
   }
   ''
     openapi-generator-cli generate \
