From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openbox: add versionCheckHook
Date: Mon, 13 Apr 2026 11:36:02 +0000
Message-ID: <509530.patch.249935e48122@nixpkgs.nixlore.dev>
In-Reply-To: <509530@nixpkgs.nixlore.dev>
References: <509530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509530/commits/249935e48122a7ddcd3e9c21cdb5a4b3490263d2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbox/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index 2ba2907bada7..eb82b79eaa8f 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -18,6 +18,7 @@
   bashNonInteractive,
   libstartup_notification,
   makeWrapper,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -94,6 +95,9 @@ stdenv.mkDerivation (finalAttrs: {
     wrapPythonProgramsIn "$out/libexec" "$out ''${pythonPath[*]}"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "X window manager for non-desktop embedded systems";
     homepage = "http://openbox.org/";
