From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: fix pnpmDepsHash mismatch
Date: Fri, 09 Oct 2026 13:25:07 +0000
Message-ID: <572125.patch.68a2689292fd@nixpkgs.nixlore.dev>
In-Reply-To: <572125@nixpkgs.nixlore.dev>
References: <572125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572125/commits/68a2689292fdc4b037438c514be6b2af0af8ca8e
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authelia/package.nix | 3 ++-
 pkgs/by-name/au/authelia/sources.nix | 8 ++++++--
 pkgs/by-name/au/authelia/web.nix     | 2 +-
 3 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/authelia/package.nix b/pkgs/by-name/au/authelia/package.nix
index a4f95f0a5729..2d648a9cc841 100644
--- a/pkgs/by-name/au/authelia/package.nix
+++ b/pkgs/by-name/au/authelia/package.nix
@@ -12,6 +12,7 @@
   nixosTests,
   authelia-web ? callPackage ./web.nix {
     inherit
+      stdenv
       nodejs
       fetchPnpmDeps
       pnpmConfigHook
@@ -24,7 +25,7 @@
 let
   buildGoModule = buildGo127Module;
 
-  inherit (import ./sources.nix { inherit fetchFromGitHub; })
+  inherit (import ./sources.nix { inherit stdenv fetchFromGitHub; })
     pname
     version
     src
diff --git a/pkgs/by-name/au/authelia/sources.nix b/pkgs/by-name/au/authelia/sources.nix
index d90371dca779..385f60827f54 100644
--- a/pkgs/by-name/au/authelia/sources.nix
+++ b/pkgs/by-name/au/authelia/sources.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub }:
+{ stdenv, fetchFromGitHub }:
 rec {
   pname = "authelia";
   version = "4.39.28";
@@ -10,5 +10,9 @@ rec {
     hash = "sha256-PeXpxj9xD8KYa2W9C1qLmzm1HR7TWseX/33GSRezseM=";
   };
   vendorHash = "sha256-Bi3cAkcVP1ZWFBuy0RfpqW7yqyV5DxSsa6gmtfLgxEA=";
-  pnpmDepsHash = "sha256-B/Au9YICuRM6+J4DojFbXf2IEWC+j1jRsU68nn08Puk=";
+  pnpmDepsHash =
+    if stdenv.hostPlatform.isAarch64 then
+      "sha256-YUInqRclRdnMzxfJKuVdXwKaRzJd9sFu16dxCAgVJI8="
+    else
+      "sha256-zIaVEjbh/LIQMqnryrgVm+46GP+9gM91WCMyAqeDnaA=";
 }
diff --git a/pkgs/by-name/au/authelia/web.nix b/pkgs/by-name/au/authelia/web.nix
index f09aba596180..4a9ebf309ba3 100644
--- a/pkgs/by-name/au/authelia/web.nix
+++ b/pkgs/by-name/au/authelia/web.nix
@@ -10,7 +10,7 @@
 let
   pnpm = pnpm_12;
 
-  inherit (import ./sources.nix { inherit fetchFromGitHub; })
+  inherit (import ./sources.nix { inherit stdenv fetchFromGitHub; })
     pname
     version
     src
