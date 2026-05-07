From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lib.options: inherit attributes instead of using `with`
Date: Thu, 07 May 2026 20:25:30 +0000
Message-ID: <517802.patch.027e4a043842@nixpkgs.nixlore.dev>
In-Reply-To: <517802@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802/commits/027e4a04384286a40370fd97a721b44ad414570b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index cf6aee62ad2a..be3ab69a72ad 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -312,6 +312,9 @@ rec {
     :::
   */
   mkPackageOption =
+    let
+      inherit (lib.types) nullOr package;
+    in
     pkgs: name:
     {
       nullable ? false,
@@ -342,7 +345,7 @@ rec {
       // {
         description =
           "The ${name'} package to use." + (if extraDescription == "" then "" else " ") + extraDescription;
-        type = with lib.types; (if nullable then nullOr else lib.id) package;
+        type = if nullable then nullOr package else package;
         ${if example != null then "example" else null} = literalExpression (
           if isList example then "${pkgsText}.${showAttrPath example}" else example
         );
