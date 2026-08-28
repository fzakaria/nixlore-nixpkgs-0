From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] stdenv/problems: pre-apply config to genAutomaticProblems
Date: Fri, 28 Aug 2026 13:24:57 +0000
Message-ID: <557381.patch.5ae9907466e0@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381/commits/5ae9907466e0337ec5958642cf6f7263ce8f1ec2
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it a bit cheaper to call the completeMetaProblems function
as the automatic problems are only generated once (per `config`
instance).
---
 pkgs/stdenv/generic/problems.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 887242e53684..ae2ef4a59e22 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -525,9 +525,13 @@ rec {
       processProblems pname problemsToHandle;
 
   completeMetaProblems =
-    config: attrs:
+    config:
+    let
+      automaticProblems = genAutomaticProblems config;
+    in
+    attrs:
     mapAttrs (name: problem: { kind = name; } // problem) (
-      (attrs.meta.problems or { }) // genAutomaticProblems config attrs
+      (attrs.meta.problems or { }) // automaticProblems attrs
     );
 
   processProblems =
