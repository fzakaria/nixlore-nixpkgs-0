From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] check-meta.nix: Optimise by avoiding double attribute
Date: Mon, 15 Dec 2025 13:36:14 +0000
Message-ID: <471029.patch.6211f8c3805b@nixpkgs.nixlore.dev>
In-Reply-To: <471029@nixpkgs.nixlore.dev>
References: <471029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471029/commits/6211f8c3805b8df5ddbc6524b06c6a5b00db3996
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably that's a historical artifact

Reapplying 360f401244eb170a85791e3e77a98c6b4b912fad
after reversal in 0b90ed8913d1bcdad80d99e1568e2139794efb08
---
 pkgs/stdenv/generic/check-meta.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 1f3dbc03087f..4bf37706a939 100644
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
