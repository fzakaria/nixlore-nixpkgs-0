From: "djmaxus" <44438314+djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mpm: passage of `pam` and `zlib` to FHSEnv
Date: Thu, 02 Apr 2026 22:25:51 +0000
Message-ID: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150/commits/076d153c6d171b0f4ef7425e5d114b078eb8c08e
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing these as targetPkgs directly from
the inputs of `package.nix` instead of
the input closure's input.
---
 pkgs/by-name/mp/mpm/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
index d0d95864d99e..06eaf80b9769 100644
--- a/pkgs/by-name/mp/mpm/package.nix
+++ b/pkgs/by-name/mp/mpm/package.nix
@@ -3,6 +3,8 @@
   lib,
   versionCheckHook,
   buildFHSEnv,
+  pam,
+  zlib,
 }:
 (buildFHSEnv {
   pname = "mpm";
@@ -11,11 +13,10 @@
   executableName = mpm-unwrapped.meta.mainProgram;
   runScript = lib.getExe mpm-unwrapped;
 
-  targetPkgs =
-    pkgs: with pkgs; [
-      pam
-      zlib
-    ];
+  targetPkgs = _: [
+    pam
+    zlib
+  ];
 
   meta = mpm-unwrapped.meta // {
     # Support only Linux platforms for the wrapped binary.
