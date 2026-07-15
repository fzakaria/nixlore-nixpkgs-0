From: "Ephemeral" <ephemeral.those316@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokapi: add cli-uploader as gokapi-cli
Date: Wed, 15 Jul 2026 14:10:29 +0000
Message-ID: <542248.patch.a2a83550ea0a@nixpkgs.nixlore.dev>
In-Reply-To: <542248@nixpkgs.nixlore.dev>
References: <542248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542248/commits/a2a83550ea0aba6c2e1e54879361c417b73090f1
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokapi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
index d70c6a626bab..689de8190e4c 100644
--- a/pkgs/by-name/go/gokapi/package.nix
+++ b/pkgs/by-name/go/gokapi/package.nix
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
   '';
 
   subPackages = [
+    "cmd/cli-uploader"
     "cmd/gokapi"
   ];
 
@@ -50,6 +51,10 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  postInstall = ''
+    mv $out/bin/cli-uploader $out/bin/gokapi-cli
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
