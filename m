From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dae: remove assertion that causes IFD
Date: Sun, 26 Apr 2026 18:52:25 +0000
Message-ID: <513761.patch.45cf5c7c6fac@nixpkgs.nixlore.dev>
In-Reply-To: <513761@nixpkgs.nixlore.dev>
References: <513761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513761/commits/45cf5c7c6fac861415afe7318362c98395e5321c
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This assertion attempts to check whether a path in a derivation exists,
causing an IFD, which is not allowed in nixpkgs.

This assertion is not necessary, as the path will be used to create a
symlink, and if it does not exist, the symlink creation will fail.

Fixes #513486.
---
 nixos/modules/services/networking/dae.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index bc907066749e..24fa4fa1a632 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -163,14 +163,6 @@ in
           };
 
         assertions = [
-          {
-            assertion = lib.pathExists (toString (genAssetsDrv cfg.assets) + "/share/v2ray");
-            message = ''
-              Packages in `assets` has no preset paths included.
-              Please set `assetsPath` instead.
-            '';
-          }
-
           {
             assertion = !((config.services.dae.config != null) && (config.services.dae.configFile != null));
             message = ''
