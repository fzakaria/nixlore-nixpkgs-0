From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: fix merge order of env attributes
Date: Thu, 19 Feb 2026 08:55:58 +0000
Message-ID: <492019.patch.15a1a072ba4a@nixpkgs.nixlore.dev>
In-Reply-To: <492019@nixpkgs.nixlore.dev>
References: <492019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492019/commits/15a1a072ba4a30c4503fc4e877e6c31f5908c88f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way the caller of the function can provide / overwrite env variables without
jumping through hoops.
---
 pkgs/build-support/go/module.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index ea266422c6d8..d62bdae4ee20 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -216,14 +216,18 @@ lib.extendMkDerivation {
 
       nativeBuildInputs = [ go ] ++ nativeBuildInputs;
 
-      env = args.env or { } // {
+      env = {
         inherit (go) GOOS GOARCH;
 
         GO111MODULE = "on";
         GOTOOLCHAIN = "local";
 
         CGO_ENABLED = args.env.CGO_ENABLED or go.CGO_ENABLED;
-
+      }
+      // (args.env or { })
+      // {
+        # Merge this after called-provided args.env since
+        # we take this from the arguments anyway, and just add the warnings
         GOFLAGS = toString (
           GOFLAGS
           ++
