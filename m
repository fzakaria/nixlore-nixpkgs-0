From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gopass: use `versionCheckHook`
Date: Tue, 16 Sep 2025 09:58:24 +0000
Message-ID: <443383.patch.eff674684863@nixpkgs.nixlore.dev>
In-Reply-To: <443383@nixpkgs.nixlore.dev>
References: <443383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443383/commits/eff6746848638fabf556ea2904f2eff8a062fe02
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 98584bfef154..0c8553a18132 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -11,9 +11,8 @@
   wl-clipboard,
   passAlias ? false,
   apple-sdk_14,
-  testers,
   nix-update-script,
-  gopass,
+  versionCheckHook,
 }:
 
 let
@@ -76,13 +75,14 @@ buildGoModule (finalAttrs: {
       --prefix PATH : "${wrapperPath}" \
       --set GOPASS_NO_REMINDER true
   '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
   passthru = {
     inherit wrapperPath;
 
-    tests.version = testers.testVersion {
-      package = gopass;
-    };
-
     updateScript = nix-update-script { };
   };
 
