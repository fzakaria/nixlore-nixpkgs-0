From: "neelamber" <24je0663@iitism.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] shuffledns: added massdns as a runtime dependency
Date: Fri, 20 Feb 2026 01:46:50 +0000
Message-ID: <492327.patch.16f259d4b2e3@nixpkgs.nixlore.dev>
In-Reply-To: <492327@nixpkgs.nixlore.dev>
References: <492327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492327/commits/16f259d4b2e3011a4aa739af13bdbdb372afaf41
X-GitHub-Login: neelamber-mishra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

formated the pacakage.nix
---
 pkgs/by-name/sh/shuffledns/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shuffledns/package.nix b/pkgs/by-name/sh/shuffledns/package.nix
index bced2aa7267f..17759c1893fd 100644
--- a/pkgs/by-name/sh/shuffledns/package.nix
+++ b/pkgs/by-name/sh/shuffledns/package.nix
@@ -22,12 +22,15 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/shuffledns" ];
 
-  nativeBuildInputs = [ makeWrapper versionCheckHook ];
+  nativeBuildInputs = [
+    makeWrapper
+    versionCheckHook
+  ];
 
-postInstall = ''
-  wrapProgram $out/bin/shuffledns \
-    --prefix PATH : ${lib.makeBinPath [ massdns ]}
-''; 
+  postInstall = ''
+    wrapProgram $out/bin/shuffledns \
+      --prefix PATH : ${lib.makeBinPath [ massdns ]}
+  '';
 
   ldflags = [
     "-s"
