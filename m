From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/resolved: apply transformations to keys within resolved section"
Date: Fri, 24 Jul 2026 21:33:41 +0000
Message-ID: <545403.patch.6d342f51fee3@nixpkgs.nixlore.dev>
In-Reply-To: <545403@nixpkgs.nixlore.dev>
References: <545403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545403/commits/6d342f51fee31e739a49cd3c0c314cad02da90df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 66353ca989dd68b3070f8932c048860e8354bc01.

In the meantime a new option was added that consumes the
`transformSettings` function, which broke by looking at just at the
Resolve section.

(cherry picked from commit 9f42db501a7ed2b7fb6094f335e5b56e9b30816b)
---
 nixos/modules/system/boot/resolved.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 78863eb82b4d..da2b57285a76 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -30,8 +30,9 @@ let
 
   dnsmasqResolve = config.services.dnsmasq.enable && config.services.dnsmasq.resolveLocalQueries;
 
-  transformSettings = settings: {
-    Resolve = lib.mapAttrs (
+  transformSettings =
+    settings:
+    lib.mapAttrs (
       key: value:
       # concat lists for options that should result in space-separated values
       if
@@ -45,8 +46,7 @@ let
         concatStringsSep " " value
       else
         value
-    ) settings.Resolve;
-  };
+    ) settings;
 
   resolvedConf = settingsToSections (transformSettings cfg.settings);
 in
