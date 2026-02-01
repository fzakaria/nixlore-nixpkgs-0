From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rumdl: prefer stdenv over stdenvNoCC
Date: Sun, 01 Feb 2026 02:52:59 +0000
Message-ID: <485818.patch.2df614136f00@nixpkgs.nixlore.dev>
In-Reply-To: <485818@nixpkgs.nixlore.dev>
References: <485818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485818/commits/2df614136f005cbee58dd58b44e914098d8abbd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Nick Cao <nickcao@nichi.co>
(cherry picked from commit 4f882d8c9fe5847eec7557b3d2d652f8a9061363)
---
 pkgs/by-name/ru/rumdl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 37a2331ada8e..95279de7536c 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   installShellFiles,
   gitMinimal,
-  stdenvNoCC,
+  stdenv,
   versionCheckHook,
   nix-update-script,
 }:
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--profile smoke"
   ];
 
-  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd rumdl \
       --bash <("$out/bin/rumdl" completions bash) \
       --fish <("$out/bin/rumdl" completions fish) \
