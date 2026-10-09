From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib/generators/toPretty: cache variables
Date: Fri, 09 Oct 2026 20:21:51 +0000
Message-ID: <572234.patch.637849adfda0@nixpkgs.nixlore.dev>
In-Reply-To: <572234@nixpkgs.nixlore.dev>
References: <572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572234/commits/637849adfda0e99529b5854c01f8f220d6eaf1fc
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index e31e5b9cd47e..366fb0241d19 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -548,6 +548,14 @@ rec {
     : The value to be pretty printed
   */
   toPretty =
+    let
+      escapeSingleline = escape [
+        "\\"
+        "\""
+        "\${"
+      ];
+      escapeMultiline = replaceStrings [ "\${" "''" ] [ "''\${" "'''" ];
+    in
     {
       allowPrettyValues ? false,
       multiline ? true,
@@ -570,12 +578,6 @@ rec {
         else if isString v then
           let
             lines = filter (v: !isList v) (split "\n" v);
-            escapeSingleline = escape [
-              "\\"
-              "\""
-              "\${"
-            ];
-            escapeMultiline = replaceStrings [ "\${" "''" ] [ "''\${" "'''" ];
             singlelineResult = "\"" + concatStringsSep "\\n" (map escapeSingleline lines) + "\"";
             multilineResult =
               let
