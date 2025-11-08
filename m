From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] julia.withPackages: fix addPackagesToPython
Date: Sat, 08 Nov 2025 12:11:33 +0000
Message-ID: <459730.patch.9ce7abb5392b@nixpkgs.nixlore.dev>
In-Reply-To: <459730@nixpkgs.nixlore.dev>
References: <459730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459730/commits/9ce7abb5392b04f99cd26e6a98e9c23b62089050
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12182c9d0cf86199688157c385874303ab49aa55)
---
 pkgs/development/julia-modules/util.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/util.nix b/pkgs/development/julia-modules/util.nix
index b1c63b2b234e..c9e3fb54e092 100644
--- a/pkgs/development/julia-modules/util.nix
+++ b/pkgs/development/julia-modules/util.nix
@@ -1,5 +1,6 @@
 {
   gitMinimal,
+  lib,
   runCommand,
 }:
 
@@ -10,7 +11,10 @@
   # See https://github.com/NixOS/nixpkgs/pull/97467#issuecomment-689315186
   addPackagesToPython =
     python: packages:
-    if python ? "env" then
+    # TODO: this stopped working because "env" ended up being a key of the base
+    # derivation like "python3" as well. Is there a robust way to determine if
+    # this Python is already wrapped?
+    if python ? "env" && lib.isDerivation python.env then
       python.override (old: {
         extraLibs = old.extraLibs ++ packages;
       })
