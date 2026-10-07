From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fleet-orbit: ensure xdg-open exists
Date: Wed, 07 Oct 2026 15:27:44 +0000
Message-ID: <571368.patch.7b15a30ecb17@nixpkgs.nixlore.dev>
In-Reply-To: <571368@nixpkgs.nixlore.dev>
References: <571368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571368/commits/7b15a30ecb17270575617b23d219aee82d8fab36
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleet-orbit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
index a655ea0a218c..41839dce0551 100644
--- a/pkgs/by-name/fl/fleet-orbit/package.nix
+++ b/pkgs/by-name/fl/fleet-orbit/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nixosTests,
   versionCheckHook,
+  xdg-utils,
 }:
 
 buildGoModule (finalAttrs: {
@@ -41,6 +42,11 @@ buildGoModule (finalAttrs: {
     ./0004-scripts-nixos.patch
   ];
 
+  postPatch = ''
+    substituteInPlace orbit/cmd/orbit/orbit.go \
+      --replace-fail '"/usr/bin/xdg-open"' '"${lib.getExe' xdg-utils "xdg-open"}"'
+  '';
+
   doInstallCheck = true;
   versionCheckProgramArg = "version";
   nativeInstallCheckInputs = [ versionCheckHook ];
