From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agdaPackages.mkDerivation: move LC_ALL into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:02:19 +0000
Message-ID: <502516.patch.59b5633f8183@nixpkgs.nixlore.dev>
In-Reply-To: <502516@nixpkgs.nixlore.dev>
References: <502516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502516/commits/59b5633f8183deed67b314ab51b8fd785fcb7d6c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/agda/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index fa7c7ff9fea6..a6c8982791f2 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -102,7 +102,7 @@ let
       installPhase ? null,
       extraExtensions ? [ ],
       ...
-    }:
+    }@args:
     let
       agdaWithPkgs = withPackages (filter (p: p ? isAgdaDerivation) buildInputs);
     in
@@ -136,12 +136,14 @@ let
             runHook postInstall
           '';
 
-      # As documented at https://github.com/NixOS/nixpkgs/issues/172752,
-      # we need to set LC_ALL to an UTF-8-supporting locale. However, on
-      # darwin, it seems that there is no standard such locale; luckily,
-      # the referenced issue doesn't seem to surface on darwin. Hence let's
-      # set this only on non-darwin.
-      LC_ALL = optionalString (!stdenv.hostPlatform.isDarwin) "C.UTF-8";
+      env = args.env or { } // {
+        # As documented at https://github.com/NixOS/nixpkgs/issues/172752,
+        # we need to set LC_ALL to an UTF-8-supporting locale. However, on
+        # darwin, it seems that there is no standard such locale; luckily,
+        # the referenced issue doesn't seem to surface on darwin. Hence let's
+        # set this only on non-darwin.
+        LC_ALL = optionalString (!stdenv.hostPlatform.isDarwin) "C.UTF-8";
+      };
 
       meta = if meta.broken or false then meta // { hydraPlatforms = platforms.none; } else meta;
 
