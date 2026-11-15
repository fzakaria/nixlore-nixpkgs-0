From: "Ravi Arnan" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgtop: restrict platforms to linux and add versionCheckHook
Date: Sun, 15 Nov 2026 11:54:45 +0000
Message-ID: <588565.patch.5b8623a9d13d@nixpkgs.nixlore.dev>
In-Reply-To: <588565@nixpkgs.nixlore.dev>
References: <588565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588565/commits/5b8623a9d13d889d7601382a7f0f6e827586dbd9
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgtop/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pk/pkgtop/package.nix b/pkgs/by-name/pk/pkgtop/package.nix
index 11081d093aea..f31d6d72e242 100644
--- a/pkgs/by-name/pk/pkgtop/package.nix
+++ b/pkgs/by-name/pk/pkgtop/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -21,6 +22,10 @@ buildGoModule (finalAttrs: {
     mv $out/bin/{cmd,pkgtop}
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
+
   meta = {
     description = "Interactive package manager and resource monitor designed for the GNU/Linux";
     homepage = "https://github.com/orhun/pkgtop";
@@ -28,5 +33,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ ravi-arnan ];
     mainProgram = "pkgtop";
+    platforms = lib.platforms.linux;
   };
 })
