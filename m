From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] scmpuff: switch to versionCheckHook
Date: Thu, 14 Aug 2025 22:16:41 +0000
Message-ID: <433801.patch.82cb3f1c8a4e@nixpkgs.nixlore.dev>
In-Reply-To: <433801@nixpkgs.nixlore.dev>
References: <433801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433801/commits/82cb3f1c8a4ed8cf4e135424b4a9e39435e0bc8f
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/sc/scmpuff/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/scmpuff/package.nix b/pkgs/by-name/sc/scmpuff/package.nix
index 3a8045cb002c..cbc5be6638b8 100644
--- a/pkgs/by-name/sc/scmpuff/package.nix
+++ b/pkgs/by-name/sc/scmpuff/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  scmpuff,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -25,10 +24,9 @@ buildGoModule rec {
     "-X main.VERSION=${version}"
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = scmpuff;
-    command = "scmpuff version";
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
 
   meta = with lib; {
     description = "Add numbered shortcuts to common git commands";
