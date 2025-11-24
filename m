From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] croc: Add versionCheckHook
Date: Mon, 24 Nov 2025 17:03:03 +0000
Message-ID: <464629.patch.a1fc22bb17ff@nixpkgs.nixlore.dev>
In-Reply-To: <464629@nixpkgs.nixlore.dev>
References: <464629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464629/commits/a1fc22bb17ff14dc1dc5bc224f9b7ba31d876657
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index eaed61dc285c..253fa34ab9ca 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   nixosTests,
   stdenv,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -45,6 +46,11 @@ buildGoModule rec {
     };
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Easily and securely send things from one computer to another";
     longDescription = ''
