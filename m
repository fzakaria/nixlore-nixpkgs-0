From: "neelamber" <24je0663@iitism.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] shuffledns: added massdns as a runtime dependency
Date: Thu, 05 Mar 2026 21:42:12 +0000
Message-ID: <496996.patch.cc1e146ba1e9@nixpkgs.nixlore.dev>
In-Reply-To: <496996@nixpkgs.nixlore.dev>
References: <496996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496996/commits/cc1e146ba1e9fe327f17bb3e67c60829868ddaa1
X-GitHub-Login: neelamber-mishra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shuffledns/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shuffledns/package.nix b/pkgs/by-name/sh/shuffledns/package.nix
index d2193128730d..99f59860b41b 100644
--- a/pkgs/by-name/sh/shuffledns/package.nix
+++ b/pkgs/by-name/sh/shuffledns/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
+  makeWrapper,  
   massdns,
 }:
 
@@ -21,9 +22,15 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/shuffledns" ];
 
-  propagatedBuildInputs = [ massdns ];
+   nativeBuildInputs = [
+    makeWrapper
+    versionCheckHook
+  ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  postInstall = ''
+    wrapProgram $out/bin/shuffledns \
+      --prefix PATH : ${lib.makeBinPath [ massdns ]}
+  '';
 
   ldflags = [
     "-s"
