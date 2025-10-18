From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdu: fix test skipping
Date: Sat, 18 Oct 2025 16:26:24 +0000
Message-ID: <453267.patch.38e68c427d90@nixpkgs.nixlore.dev>
In-Reply-To: <453267@nixpkgs.nixlore.dev>
References: <453267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453267/commits/38e68c427d900dfd09da502cef3eb6625f1aff47
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wasn't working as intended, as the skip flag was added
twice, which caused the second occurrence to overwrite the first,
and the build to fail on aarch64-linux, see
https://hydra.nixos.org/build/308978158/nixlog/1

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/gd/gdu/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gd/gdu/package.nix b/pkgs/by-name/gd/gdu/package.nix
index 39d4e677d915..22594fac7452 100644
--- a/pkgs/by-name/gd/gdu/package.nix
+++ b/pkgs/by-name/gd/gdu/package.nix
@@ -42,11 +42,14 @@ buildGoModule (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  checkFlags = [
-    # https://github.com/dundee/gdu/issues/371
-    "-skip=TestStoredAnalyzer"
-    "-skip=TestAnalyzePathWithIgnoring"
-  ];
+  checkFlags =
+    let
+      skippedTests = [
+        "TestStoredAnalyzer" # https://github.com/dundee/gdu/issues/371
+        "TestAnalyzePathWithIgnoring"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   doInstallCheck = true;
 
