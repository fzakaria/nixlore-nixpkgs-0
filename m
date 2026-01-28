From: "CactiChameleon9" <51231053+CactiChameleon9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] micro: use versionCheckHook
Date: Wed, 28 Jan 2026 14:14:14 +0000
Message-ID: <484744.patch.bc2232d9fadb@nixpkgs.nixlore.dev>
In-Reply-To: <484744@nixpkgs.nixlore.dev>
References: <484744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484744/commits/bc2232d9fadb279c449d6adf964ffcb56ddbd078
X-GitHub-Login: CactiChameleon9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micro/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
index 9db5cb978321..9515b2c9fe69 100644
--- a/pkgs/by-name/mi/micro/package.nix
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
+  versionCheckHook,
   # Deprecated options
   # Remove them as soon as possible
   withXclip ? null,
@@ -69,6 +70,9 @@ let
       wrapper = callPackage ./wrapper.nix { micro = self; };
     };
 
+    nativeInstallCheckInputs = [ versionCheckHook ];
+    doInstallCheck = true;
+
     meta = {
       homepage = "https://micro-editor.github.io";
       changelog = "https://github.com/micro-editor/micro/releases/";
