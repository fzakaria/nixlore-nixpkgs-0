From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: add all positions to meta without merges
Date: Fri, 01 Aug 2025 13:52:09 +0000
Message-ID: <430132.patch.60d2cc07ad97@nixpkgs.nixlore.dev>
In-Reply-To: <430132@nixpkgs.nixlore.dev>
References: <430132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430132/commits/60d2cc07ad97e33578d9cd7f64c9df1ceae058ce
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove usage of filterAttrs and two more attrset merges. Saves more
time and memory.
---
 pkgs/stdenv/generic/check-meta.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index f5f229290dec..213da04d7695 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -26,7 +26,6 @@ let
     isAttrs
     isString
     mapAttrs
-    filterAttrs
     ;
 
   inherit (lib.lists)
@@ -576,6 +575,8 @@ let
     let
       outputs = attrs.outputs or [ "out" ];
       hasOutput = out: builtins.elem out outputs;
+      maintainersPosition = builtins.unsafeGetAttrPos "maintainers" (attrs.meta or { });
+      teamsPosition = builtins.unsafeGetAttrPos "teams" (attrs.meta or { });
     in
     {
       # `name` derivation attribute includes cross-compilation cruft,
@@ -604,19 +605,17 @@ let
         )
       ]
       ++ optional (hasOutput "man") "man";
-    }
-    // (filterAttrs (_: v: v != null) {
+
       # CI scripts look at these to determine pings. Note that we should filter nulls out of this,
       # or nix-env complains: https://github.com/NixOS/nix/blob/2.18.8/src/nix-env/nix-env.cc#L963
-      maintainersPosition = builtins.unsafeGetAttrPos "maintainers" (attrs.meta or { });
-      teamsPosition = builtins.unsafeGetAttrPos "teams" (attrs.meta or { });
-    })
-    // attrs.meta or { }
-    # Fill `meta.position` to identify the source location of the package.
-    // optionalAttrs (pos != null) {
-      position = pos.file + ":" + toString pos.line;
+      ${if maintainersPosition == null then null else "maintainersPosition"} = maintainersPosition;
+      ${if teamsPosition == null then null else "teamsPosition"} = teamsPosition;
     }
+    // attrs.meta or { }
     // {
+      # Fill `meta.position` to identify the source location of the package.
+      ${if pos == null then null else "position"} = pos.file + ":" + toString pos.line;
+
       # Maintainers should be inclusive of teams.
       # Note that there may be external consumers of this API (repology, for instance) -
       # if you add a new maintainer or team attribute please ensure that this expectation is still met.
