From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] go-sendxmpp: Add versionCheckHook
Date: Thu, 13 Nov 2025 15:57:06 +0000
Message-ID: <461286.patch.e08c51dddae5@nixpkgs.nixlore.dev>
In-Reply-To: <461286@nixpkgs.nixlore.dev>
References: <461286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461286/commits/e08c51dddae5c9662b5f95faed0bb37cc9575281
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-sendxmpp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/go/go-sendxmpp/package.nix b/pkgs/by-name/go/go-sendxmpp/package.nix
index 90aeea6276e4..55b32ccb4b93 100644
--- a/pkgs/by-name/go/go-sendxmpp/package.nix
+++ b/pkgs/by-name/go/go-sendxmpp/package.nix
@@ -4,6 +4,7 @@
   lib,
   nix-update-script,
   testers,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -27,6 +28,12 @@ buildGoModule (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Tool to send messages or files to an XMPP contact or MUC";
     homepage = "https://salsa.debian.org/mdosch/go-sendxmpp";
