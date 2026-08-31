From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.mixRelease: add bash to buildInputs
Date: Mon, 31 Aug 2026 04:11:44 +0000
Message-ID: <558236.patch.e253869b32a9@nixpkgs.nixlore.dev>
In-Reply-To: <558236@nixpkgs.nixlore.dev>
References: <558236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558236/commits/e253869b32a91b18d3d05651bb4635a718e3ebb1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for properly patching the mix release shell scripts shebangs
---
 pkgs/development/beam-modules/mix-release.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 56e62453113a..fcb383936249 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  bashNonInteractive,
   elixir,
   erlang,
   hex,
@@ -120,7 +121,13 @@ lib.extendMkDerivation {
             makeWrapper
           ];
 
-      buildInputs = buildInputs ++ lib.optionals (escriptBinName != null) [ erlang ];
+      buildInputs = [
+        bashNonInteractive
+      ]
+      ++ buildInputs
+      ++ lib.optionals (escriptBinName != null) [
+        erlang
+      ];
 
       __structuredAttrs = true;
       strictDeps = true;
