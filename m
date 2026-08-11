From: "slashformotion" <slashformotion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: add update script
Date: Tue, 11 Aug 2026 21:08:01 +0000
Message-ID: <551631.patch.abd3c31da6c3@nixpkgs.nixlore.dev>
In-Reply-To: <551631@nixpkgs.nixlore.dev>
References: <551631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551631/commits/abd3c31da6c3da2a287271d6c026df15ea957715
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index b1bc9c02e9bb..7fe80b261ab2 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
@@ -27,6 +28,8 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   postInstall = ''
     installShellCompletion --cmd gok \
       --bash <($out/bin/gok completion bash) \
@@ -38,7 +41,10 @@ buildGoModule (finalAttrs: {
     description = "Turn your Go program(s) into an appliance running on the Raspberry Pi 3, Pi 4, Pi 5, Pi Zero 2 W, or amd64 PCs";
     homepage = "https://github.com/gokrazy/gokrazy";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ shayne ];
+    maintainers = with lib.maintainers; [
+      shayne
+      slashformotion
+    ];
     mainProgram = "gok";
   };
 })
