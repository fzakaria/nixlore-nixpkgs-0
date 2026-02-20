From: "neelamber" <24je0663@iitism.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] shuffledns: added massdns as a runtime dependency
Date: Fri, 20 Feb 2026 01:46:49 +0000
Message-ID: <492327.patch.1db4451459e0@nixpkgs.nixlore.dev>
In-Reply-To: <492327@nixpkgs.nixlore.dev>
References: <492327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492327/commits/1db4451459e0d530b7c6139d889974a4bbf000b2
X-GitHub-Login: neelamber-mishra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

used makewrapper instead of propagateBuildInputs due to closure which
prevents unnecessary closure pollution
---
 pkgs/by-name/sh/shuffledns/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shuffledns/package.nix b/pkgs/by-name/sh/shuffledns/package.nix
index d2193128730d..bced2aa7267f 100644
--- a/pkgs/by-name/sh/shuffledns/package.nix
+++ b/pkgs/by-name/sh/shuffledns/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
+  makeWrapper,
   massdns,
 }:
 
@@ -21,9 +22,12 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/shuffledns" ];
 
-  propagatedBuildInputs = [ massdns ];
+  nativeBuildInputs = [ makeWrapper versionCheckHook ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+postInstall = ''
+  wrapProgram $out/bin/shuffledns \
+    --prefix PATH : ${lib.makeBinPath [ massdns ]}
+''; 
 
   ldflags = [
     "-s"
