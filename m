From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pingtunnel: add versionCheckHook
Date: Sun, 25 Oct 2026 06:48:33 +0000
Message-ID: <578646.patch.9baba611496b@nixpkgs.nixlore.dev>
In-Reply-To: <578646@nixpkgs.nixlore.dev>
References: <578646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578646/commits/9baba611496bc77627e3f25895b8663dbaa40a72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtunnel/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pi/pingtunnel/package.nix b/pkgs/by-name/pi/pingtunnel/package.nix
index 29045bfc10b7..8fc4b49e6c64 100644
--- a/pkgs/by-name/pi/pingtunnel/package.nix
+++ b/pkgs/by-name/pi/pingtunnel/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,12 +18,18 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-XC55zV7HTro9kJummsuEbMzFwyV/udbgVCQGa3A9ILU=";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   ldflags = [ "-s" ];
 
   postInstall = ''
     mv $out/bin/cmd $out/bin/pingtunnel
   '';
 
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "-v" ];
+
   meta = {
     description = "Tool that send TCP/UDP traffic over ICMP";
     homepage = "https://github.com/esrrhs/pingtunnel";
