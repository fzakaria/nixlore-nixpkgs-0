From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] check-meta.nix: Remove unnecessery check-meta attributes
Date: Fri, 09 Jan 2026 21:23:55 +0000
Message-ID: <478539.patch.2032a6b83bbf@nixpkgs.nixlore.dev>
In-Reply-To: <478539@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539/commits/2032a6b83bbf3b2b80525c845215eec3c85c180f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attributes of the warning/invalid values are never used anywhere,
and maintaining these would make future changes harder
---
 pkgs/stdenv/generic/check-meta.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 95de2a144df9..1bcfc904c9ae 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -694,8 +694,7 @@ let
 
           handled = if elem warning.reason showWarnings then trace msg true else true;
         in
-        warning
-        // {
+        {
           valid = "warn";
           handled = handled;
         }
@@ -713,8 +712,7 @@ let
 
         handled = if config ? handleEvalIssue then config.handleEvalIssue invalid.reason msg else throw msg;
       in
-      invalid
-      // {
+      {
         valid = "no";
         handled = handled;
       };
