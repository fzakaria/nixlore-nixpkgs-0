From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] check-meta.nix: Optimise by avoiding double attribute
Date: Mon, 01 Dec 2025 21:07:22 +0000
Message-ID: <466947.patch.360f401244eb@nixpkgs.nixlore.dev>
In-Reply-To: <466947@nixpkgs.nixlore.dev>
References: <466947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466947/commits/360f401244eb170a85791e3e77a98c6b4b912fad
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably that's a historical artifact
---
 pkgs/stdenv/generic/check-meta.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index abfca2adc449..a5913c8a2e28 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -302,8 +302,9 @@ let
     '';
 
   handleEvalIssue =
-    { meta, attrs }:
     {
+      meta,
+      attrs,
       reason,
       errormsg ? "",
       remediation,
@@ -324,8 +325,9 @@ let
     handler msg;
 
   handleEvalWarning =
-    { meta, attrs }:
     {
+      meta,
+      attrs,
       reason,
       errormsg ? "",
       remediation,
@@ -751,9 +753,15 @@ let
           if valid == "yes" then
             true
           else if valid == "no" then
-            (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg remediation; })
+            (handleEvalIssue {
+              inherit meta attrs;
+              inherit (validity) reason errormsg remediation;
+            })
           else if valid == "warn" then
-            (handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg remediation; })
+            (handleEvalWarning {
+              inherit meta attrs;
+              inherit (validity) reason errormsg remediation;
+            })
           else
             throw "Unknown validity: '${valid}'"
         );
