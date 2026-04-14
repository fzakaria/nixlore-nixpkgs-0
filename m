From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: add support for __structuredAttrs & strictDeps
Date: Tue, 14 Apr 2026 10:44:38 +0000
Message-ID: <509888.patch.b6ae3c1a3b92@nixpkgs.nixlore.dev>
In-Reply-To: <509888@nixpkgs.nixlore.dev>
References: <509888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509888/commits/b6ae3c1a3b927c571a195e940331d4c353d15c32
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable adding new packages to nixpkgs that are defined using buildEnv,
without triggering new nixpkgs-vet CI failures. See:

https://github.com/NixOS/nixpkgs-vet/pull/203

In the future, enable `__structuredAttrs` and `strictDeps` by default.
---
 pkgs/build-support/buildenv/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index e694a9b838e1..58d9c10af778 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -64,6 +64,10 @@ lib.makeOverridable (
 
     passthru ? { },
     meta ? { },
+
+    __structuredAttrs ? false,
+    # TODO(@Artturin): enable strictDeps always
+    strictDeps ? false,
   }:
   let
     chosenOutputs = map (drv: {
@@ -106,6 +110,8 @@ lib.makeOverridable (
           postBuild
           nativeBuildInputs
           buildInputs
+          __structuredAttrs
+          strictDeps
           ;
         pathsToLinkJSON = builtins.toJSON pathsToLink;
         pkgs = builtins.toJSON chosenOutputs;
