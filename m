From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zfp: add versionCheckHook
Date: Tue, 11 Aug 2026 22:21:36 +0000
Message-ID: <551647.patch.25a55d723239@nixpkgs.nixlore.dev>
In-Reply-To: <551647@nixpkgs.nixlore.dev>
References: <551647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551647/commits/25a55d723239ebb74dc8636c54a88d19acb4e391
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zf/zfp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index 26fe86b39cd9..5ccc3858259c 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -16,6 +16,7 @@
   enableOpenMP ? true,
   enablePython ? true,
   enableUtilities ? true,
+  versionCheckHook,
 }@inputs:
 
 let
@@ -98,6 +99,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "ARGS=\"--exclude-regex testzfp\""
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
       moduleNames = [ "zfp" ];
