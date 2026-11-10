From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchpypi: fix purl normalization
Date: Tue, 10 Nov 2026 21:03:41 +0000
Message-ID: <586395.patch.68dd621b4e4e@nixpkgs.nixlore.dev>
In-Reply-To: <586395@nixpkgs.nixlore.dev>
References: <586395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586395/commits/68dd621b4e4e0584ae404fa65384e2b1d3bb55c8
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpypi/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchpypi/default.nix b/pkgs/build-support/fetchpypi/default.nix
index 453883ac13f2..e9cb19da8abf 100644
--- a/pkgs/build-support/fetchpypi/default.nix
+++ b/pkgs/build-support/fetchpypi/default.nix
@@ -45,6 +45,17 @@ let
     in
     compute (removeAttrs attrs [ "format" ]);
 
+  # Normalize a PyPI package name per PEP 503 / purl-spec:
+  # lowercase, then collapse runs of '.', '_', '-' to a single '-'.
+  # https://github.com/package-url/purl-spec/blob/main/types/pypi-definition.json
+  normalizePypiName =
+    name:
+    let
+      lowered = lib.strings.toLower name;
+      parts = builtins.filter builtins.isString (builtins.split "[._-]+" lowered);
+    in
+    builtins.concatStringsSep "-" parts;
+
 in
 lib.makeOverridable (
   {
@@ -65,8 +76,8 @@ lib.makeOverridable (
     meta = {
       identifiers.purlParts = {
         type = "pypi";
-        # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/pypi-definition.md
-        spec = "${pname}@${version}";
+        # https://github.com/package-url/purl-spec/blob/main/types/pypi-definition.json
+        spec = "${normalizePypiName pname}@${version}";
       };
     };
   in
