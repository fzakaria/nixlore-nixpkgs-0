From: "Michal Trybus" <komar007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] marksman: switch to versionCheckHook
Date: Wed, 26 Nov 2025 05:30:25 +0000
Message-ID: <465158.patch.66231cfa7dc9@nixpkgs.nixlore.dev>
In-Reply-To: <465158@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158/commits/66231cfa7dc99cdee8974b9b58637871f7f92163
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marksman/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
index f6376129e81d..c93feca80cf9 100644
--- a/pkgs/by-name/ma/marksman/package.nix
+++ b/pkgs/by-name/ma/marksman/package.nix
@@ -3,8 +3,7 @@
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
-  marksman,
-  testers,
+  versionCheckHook,
 }:
 
 let
@@ -40,12 +39,11 @@ buildDotnetModule (finalAttrs: {
 
   passthru = {
     updateScript = ./update.sh;
-    tests.version = testers.testVersion {
-      package = marksman;
-      command = "marksman --version";
-    };
   };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Language Server for Markdown";
     longDescription = ''
