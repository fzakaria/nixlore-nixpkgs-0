From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP: fix it
Date: Fri, 25 Jul 2025 13:24:16 +0000
Message-ID: <428328.patch.0827dd3a5c55@nixpkgs.nixlore.dev>
In-Reply-To: <428328@nixpkgs.nixlore.dev>
References: <428328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428328/commits/0827dd3a5c552921a70fdf6bffa300887575172e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly more complicated than I thought; needs a weird helper.
Stopping here for now. Do we want this?

TODO:
 - Update the release note with complete fixes instead of the current dubious ones
---
 nixos/modules/config/shells-environment.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index f8a6ddf8956a..d6a8941180a2 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -9,7 +9,7 @@
 }:
 let
 
-  inherit (lib) filterAttrs;
+  inherit (lib) all filterAttrs isList;
 
   cfg = config.environment;
 
@@ -29,7 +29,7 @@ let
 
       exportVariables = lib.mapAttrsToList (
         n: v: ''export ${n}="${lib.concatStringsSep ":" v}"''
-      ) (filterAttrs (k: v: v != null) allVariables);
+      ) (filterAttrs (_n: v: v != null && (isList v -> ! all isNull v)) allVariables);
     in
     lib.concatStringsSep "\n" exportVariables;
 in
