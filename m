From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrepl: fix shown version
Date: Mon, 23 Feb 2026 21:59:35 +0000
Message-ID: <493463.patch.6dd7ebcc744f@nixpkgs.nixlore.dev>
In-Reply-To: <493463@nixpkgs.nixlore.dev>
References: <493463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493463/commits/6dd7ebcc744fc6ce68a643702abf81d66d8e331f
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zrepl/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zr/zrepl/package.nix b/pkgs/by-name/zr/zrepl/package.nix
index 319af942b54e..63b9ae810b5d 100644
--- a/pkgs/by-name/zr/zrepl/package.nix
+++ b/pkgs/by-name/zr/zrepl/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   makeWrapper,
+  versionCheckHook,
   nixosTests,
   openssh,
 }:
@@ -28,7 +29,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/zrepl/zrepl/version.zreplVersion=${finalAttrs.version}"
+    "-X github.com/zrepl/zrepl/internal/version.zreplVersion=${finalAttrs.version}"
   ];
 
   postInstall = ''
@@ -40,6 +41,10 @@ buildGoModule (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ openssh ]}
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
   passthru.tests = {
     inherit (nixosTests) zrepl;
   };
