From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.sources.toSourceAttributes: default filter to null
Date: Sat, 27 Jun 2026 21:55:30 +0000
Message-ID: <536129.patch.22842dedeeae@nixpkgs.nixlore.dev>
In-Reply-To: <536129@nixpkgs.nixlore.dev>
References: <536129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536129/commits/22842dedeeae431648b0234188d70ad98b830f79
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index fe2d06bd7318..48e141baa0e3 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -162,7 +162,8 @@ let
     in
     fromSourceAttributes {
       inherit (orig) origSrc;
-      filter = path: type: filter path type && orig.filter path type;
+      filter =
+        if orig.filter == null then filter else path: type: filter path type && orig.filter path type;
       name = if name != null then name else orig.name;
     };
 
@@ -191,11 +192,14 @@ let
       attrs
       // {
         filter =
-          path: type:
-          let
-            r = attrs.filter path type;
-          in
-          builtins.trace "${attrs.name}.filter ${path} = ${boolToString r}" r;
+          if attrs.filter == null then
+            path: type: builtins.trace "${attrs.name}.filter ${path} = true" true
+          else
+            path: type:
+            let
+              r = attrs.filter path type;
+            in
+            builtins.trace "${attrs.name}.filter ${path} = ${boolToString r}" r;
       }
     )
     // {
@@ -416,7 +420,7 @@ let
     {
       # The original path
       origSrc = if isFiltered then src.origSrc else src;
-      filter = if isFiltered then src.filter else _: _: true;
+      filter = if isFiltered then src.filter else null; # make sure to handle this!
       name = if isFiltered then src.name else "source";
     };
 
