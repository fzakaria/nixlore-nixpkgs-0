From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/treefmt: add jq for json terraform-providers
Date: Tue, 17 Nov 2026 07:39:55 +0000
Message-ID: <589373.patch.168526212146@nixpkgs.nixlore.dev>
In-Reply-To: <589373@nixpkgs.nixlore.dev>
References: <589373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589373/commits/168526212146411056a1eaacdfbc8ff0073c6beb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the providers file is sorted automatically if the update script (which can also add new providers) is used but otherwise sorting is enforced manually. The update script uses jq for changes and sorting so also using it here for consistency.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 ci/treefmt.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/ci/treefmt.nix b/ci/treefmt.nix
index 57fa0703dec7..e338593f9a81 100644
--- a/ci/treefmt.nix
+++ b/ci/treefmt.nix
@@ -89,6 +89,31 @@
         priority = 1;
       };
 
+      jq = {
+        command = lib.getExe (
+          pkgs.writeShellApplication {
+            name = "jq-wrapper";
+            runtimeInputs = [
+              pkgs.jq
+              pkgs.diffutils
+            ];
+            text = ''
+              tmp=$(mktemp)
+              trap 'rm -f "$tmp"' EXIT
+              for file in "$@"; do
+                jq --sort-keys . "$file" >"$tmp"
+                if ! cmp -s "$tmp" "$file"; then
+                  cp "$tmp" "$file"
+                fi
+              done
+            '';
+          }
+        );
+        includes = [
+          "pkgs/applications/networking/cluster/terraform-providers/providers.json"
+        ];
+      };
+
       keep-sorted = {
         command = lib.getExe pkgs.keep-sorted;
         includes = [ "*" ];
