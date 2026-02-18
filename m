From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: make it possible to use `impureEnvVars` for username and token
Date: Wed, 18 Feb 2026 15:23:41 +0000
Message-ID: <491792.patch.fc2b06c28c5a@nixpkgs.nixlore.dev>
In-Reply-To: <491792@nixpkgs.nixlore.dev>
References: <491792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491792/commits/fc2b06c28c5aa785965648fdc2bedd0d384f7130
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to download factorio without needing to use overrides
or exposing the values in the store
---
 pkgs/by-name/fa/factorio/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 5e837a84b1e7..8ebb23e358e1 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -139,7 +139,12 @@ let
                 "token@token"
               ];
             })
-            (_: {
+            (prevAttrs: {
+              impureEnvVars = prevAttrs.impureEnvVars or [ ] ++ [
+                "NIX_FACTORIO_USERNAME"
+                "NIX_FACTORIO_TOKEN"
+              ];
+
               # This preHook hides the credentials from /proc
               preHook =
                 if username != "" && token != "" then
@@ -149,8 +154,12 @@ let
                   ''
                 else
                   ''
-                    # Deliberately failing since username/token was not provided, so we can't fetch.
-                    exit 1
+                    if [[ -z "''${NIX_FACTORIO_USERNAME}" || -z "''${NIX_FACTORIO_TOKEN}" ]]; then
+                      # Deliberately failing since username/token was not provided, so we can't fetch.
+                      exit 1
+                    fi
+                    echo -n "$NIX_FACTORIO_USERNAME" >username
+                    echo -n "$NIX_FACTORIO_TOKEN"    >token
                   '';
               failureHook = ''
                 cat <<EOF
