From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdePackages: drop debug workarounds
Date: Tue, 25 Nov 2025 17:03:49 +0000
Message-ID: <464987.patch.51e713ac9a97@nixpkgs.nixlore.dev>
In-Reply-To: <464987@nixpkgs.nixlore.dev>
References: <464987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464987/commits/51e713ac9a978ba776254bb7056687c4485d1a2b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things are generally not broken now (except kajongg, we don't talk about kajongg)
---
 pkgs/kde/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 03436b9bf0e6..cbb0d5fff6cf 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -37,8 +37,6 @@ let
           inherit (v) version;
         }
       ) allUrls;
-
-      debugAlias = set: lib.dontRecurseIntoAttrs (lib.filterAttrs (k: v: !v.meta.broken) set);
     in
     (
       qt6Packages
@@ -46,12 +44,13 @@ let
       // gear
       // plasma
       // {
-        inherit sources;
-
         # Aliases to simplify test-building entire package sets
-        frameworks = debugAlias frameworks;
-        gear = debugAlias gear;
-        plasma = debugAlias plasma;
+        inherit
+          sources
+          frameworks
+          gear
+          plasma
+          ;
 
         mkKdeDerivation = self.callPackage (import ./lib/mk-kde-derivation.nix self) { };
 
