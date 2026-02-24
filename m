From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "ncps: workaround older Go version in the master branch"
Date: Tue, 24 Feb 2026 17:46:12 +0000
Message-ID: <493732.patch.f22d377d939f@nixpkgs.nixlore.dev>
In-Reply-To: <493732@nixpkgs.nixlore.dev>
References: <493732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493732/commits/f22d377d939f3da8f646602ae257b9a1821f1cb2
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0ba37620224593dbdfae96fdeb88dd01a363a257.
---
 pkgs/by-name/nc/ncps/package.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 197ffc0c52e0..ea2a5e702d8c 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -3,7 +3,6 @@
   curl,
   dbmate,
   fetchFromGitHub,
-  go,
   jq,
   lib,
   makeWrapper,
@@ -30,15 +29,6 @@ buildGoModule (finalAttrs: {
     hash = "sha256-cu7fgzQTpo8aLpK0/kJ3xcCVFCmFMQ6RKwUWW5Zwu6s=";
   };
 
-  # XXX: ncps is built with Go 1.25.6 that is available in release-25.11 but
-  # master is currently still using 1.25.5 (update waiting in the
-  # staging/staging-next branches.) This is a workaround for this issue and
-  # will automatically becomes no-op once Go is updated.
-  preBuild = lib.optionalString (go.version == "1.25.5") ''
-    sed -e 's:go 1.25.6:go 1.25.5:g' -i go.mod
-    sed -e 's:go 1.25.6:go 1.25.5:g' -i nix/dbmate-wrapper/src/go.mod
-  '';
-
   vendorHash = "sha256-QZikr0kE/kvnI4RG02lxVpG4teTg3Uo68st9xLlbfm0=";
 
   ldflags = [
@@ -112,14 +102,6 @@ buildGoModule (finalAttrs: {
 
       src = "${finalAttrs.src}/nix/dbmate-wrapper/src";
 
-      # XXX: ncps is built with Go 1.25.6 that is available in release-25.11 but
-      # master is currently still using 1.25.5 (update waiting in the
-      # staging/staging-next branches.) This is a workaround for this issue and
-      # will automatically becomes no-op once Go is updated.
-      preBuild = lib.optionalString (go.version == "1.25.5") ''
-        sed -e 's:go 1.25.6:go 1.25.5:g' -i go.mod
-      '';
-
       vendorHash = null;
 
       buildInputs = lib.singleton dbmate;
