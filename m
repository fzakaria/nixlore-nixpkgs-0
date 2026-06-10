From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Wed, 10 Jun 2026 21:46:07 +0000
Message-ID: <526068.c4674875085@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4674875085
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this (untested)

Patch
```patch
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index ff036bff42..dd06ddf4e8 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -98,9 +98,7 @@
     i: n: v:
     "${i}${toString n} = ${v}";
 
-  isPrimitive =
-    v:
-    isInt v || isBool v || isString v || isPath v || isDerivation v || (isList v && all isPrimitive v);
+  isPrimitive = v: !isAttrs v || isDerivation v;
 
   formatPrimitive =
     v:
@@ -110,8 +108,6 @@
       yesOrNo v
     else if isString v then
       v
-    else if isList v then
-      concatStringsSep " " (map formatPrimitive v)
     else if isPath v || isDerivation v then
       # paths -> copy to store
       # derivations -> just use output path instead of looping over the attrs
@@ -121,63 +117,51 @@
 
   formatKeyValue =
     indent: n: v:
-    if v == null then
-      [ ]
-    else if isPrimitive v then
-      toOption indent n (formatPrimitive v)
-    else if isList v then
-      # handle primitive values before non-primitive ones
-      (map (formatKeyValue indent n) (filter isPrimitive v))
-      ++ (map (formatKeyValue indent n) (filter (e: !isPrimitive e) v))
-    else if isAttrs v && v ? _section then
-      let
-        sectionTitle = concatStringsSep " " (
-          filter (s: s != null) [
-            v._section.type
-            v._section.name
-          ]
-        );
-        inner = removeAttrs v [ "_section" ];
-      in
-      concatStringsSep "\n" (
-        [ "${indent}${sectionTitle} {" ]
-        ++ flatten (mapAttrsToList (primitiveLinesFor "${indent}  ") inner)
-        ++ flatten (mapAttrsToList (sectionLinesFor "${indent}  ") inner)
-        ++ [ "${indent}}" ]
-      )
-    else if isAttrs v then
-      concatStringsSep "\n" (
-        [ "${indent}${n} {" ]
-        ++ flatten (mapAttrsToList (primitiveLinesFor "${indent}  ") v)
-        ++ flatten (mapAttrsToList (sectionLinesFor "${indent}  ") v)
-        ++ [ "${indent}}" ]
-      )
-    else
-      throw (traceSeq v "services.dovecot2.settings: unexpected type");
+    primitiveLinesFor indent n v ++ sectionLinesFor indent n v;
+
+  formatSection =
+    indent: n: v:
+    let
+      sectionTitle =
+        if v ? _section then
+          concatStringsSep " " (
+            filter (s: s != null) [
+              v._section.type
+              v._section.name
+            ]
+          )
+        else
+          n;
+      inner = removeAttrs v [ "_section" ];
+    in
+    concatStringsSep "\n" (
+      [ "${indent}${sectionTitle} {" ]
+      ++ flatten (mapAttrsToList (primitiveLinesFor "${indent}  ") inner)
+      ++ flatten (mapAttrsToList (sectionLinesFor "${indent}  ") inner)
+      ++ [ "${indent}}" ]
+    );
 
   # emit lines for a k=v pair only when the value is a primitive
   primitiveLinesFor =
     indent: n: v:
-    if isPrimitive v then
-      # primitives -> just call formatKeyValue
-      formatKeyValue indent n v
-    else if isList v then
-      # call formatKeyValue for primitive elements of mixed list
-      map (e: formatKeyValue indent n e) (filter isPrimitive v)
-    else
-      [ ];
+    let
+      primitives = filter isPrimitive (flatten [ v ]);
+    in
+    # Only emit an empty list if the original entry was also an empty list.
+    # This is so that values like k = [{ ... }] will not produce an output
+    # here, but k = [] will, even though they result in the same
+    # primitives = [].
+    optional (primitives == [ ] && v != [ ]) (
+      toOption indent n (concatMapStringsSep " " formatPrimitive primitives)
+    );
 
   # emit lines for a k=v pair only when the value is *not* a primitive
   sectionLinesFor =
     indent: n: v:
-    if isList v then
-      # list -> emit only non-primitive elements
-      map (e: formatKeyValue indent n e) (filter (e: !isPrimitive e) v)
-    else if !isPrimitive v then
-      # attrs -> render as block
-      formatKeyValue indent n v
-    else
-      [ ];
+    let
+      sections = filter (e: !isPrimitive e) (flatten [ v ]);
+    in
+    map (e: formatSection indent n e) sections;
 
   doveConf =
     let

```
Key observation is that k = [a] should render the same as k = a, so if we just treat everything as lists there isn't as much special handling for lists. And isPrimitive is now only used for single items and never called for lists.
