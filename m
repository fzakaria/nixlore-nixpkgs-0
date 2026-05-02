From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonSchemaCatalogs: use structuredAttrs instead of passAsFile
Date: Sat, 02 May 2026 00:17:57 +0000
Message-ID: <515675.patch.1ac4f45ea310@nixpkgs.nixlore.dev>
In-Reply-To: <515675@nixpkgs.nixlore.dev>
References: <515675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515675/commits/1ac4f45ea310c93ef592bbaf73a03ad86e61049b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/json-schema/lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/json-schema/lib.nix b/pkgs/data/json-schema/lib.nix
index 7202de3ba70a..599c58c40fce 100644
--- a/pkgs/data/json-schema/lib.nix
+++ b/pkgs/data/json-schema/lib.nix
@@ -85,7 +85,6 @@ let
             }) group;
           }) groups;
         };
-        passAsFile = [ "catalogJson" ];
         passthru = {
           inherit groups;
         };
@@ -93,6 +92,7 @@ let
           jq
           json-schema-catalog-rs
         ];
+        __structuredAttrs = true;
       }
       // lib.optionalAttrs (version != null) {
         inherit version;
@@ -105,7 +105,7 @@ let
         mkdir -p "$out_dir"
 
         # Write the catalog JSON. `jq` formats it nicely.
-        jq . <"$catalogJsonPath" >"$out_file"
+        printf "%s" "$catalogJson" | jq . >"$out_file"
 
         json-schema-catalog check "$out_file"
       '';
