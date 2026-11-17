From: "Alan Clucas" <alan@clucas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argo-workflows: fix darwin build
Date: Tue, 17 Nov 2026 04:17:00 +0000
Message-ID: <589310.patch.30792cac346b@nixpkgs.nixlore.dev>
In-Reply-To: <589310@nixpkgs.nixlore.dev>
References: <589310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589310/commits/30792cac346b5ac1b2ce93debf077c40daa9924e
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generating shell completions runs the built argo binary, whose
modernc.org/libc dependency reads /etc/protocols during init and
panics when the Darwin sandbox denies access. Redirect it to iana-etc
with libredirect while building on Darwin.

Assisted-by: Claude Code (Claude Opus 5.5)
Claude-Session: https://claude.ai/code/session_01CyoCekkV2BGBvomz7H6sAy
---
 pkgs/by-name/ar/argo-workflows/package.nix | 35 ++++++++++++++--------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index 5ee7f1213e3d..f4586fc7343b 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -4,6 +4,8 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  iana-etc,
+  libredirect,
   pkgsBuildBuild,
 }:
 
@@ -28,7 +30,8 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-  ];
+  ]
+  ++ lib.optionals stdenv.buildPlatform.isDarwin [ libredirect.hook ];
 
   preBuild = ''
     mkdir -p ui/dist/app
@@ -49,17 +52,25 @@ buildGoModule (finalAttrs: {
     "-X github.com/argoproj/argo-workflows/v4.version=${finalAttrs.version}"
   ];
 
-  postInstall = ''
-    for shell in bash zsh fish; do
-      ${
-        if (stdenv.buildPlatform == stdenv.hostPlatform) then
-          "$out/bin/argo"
-        else
-          "${pkgsBuildBuild.argo-workflows}/bin/argo"
-      } completion $shell > argo.$shell
-      installShellCompletion argo.$shell
-    done
-  '';
+  # modernc.org/libc reads /etc/protocols and /etc/services during package
+  # init. It falls back to a built-in table when they do not exist, but panics
+  # when they exist and are unreadable, which is what the Darwin sandbox
+  # produces. Redirect them so the completion generation below can run.
+  postInstall =
+    lib.optionalString stdenv.buildPlatform.isDarwin ''
+      export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
+    ''
+    + ''
+      for shell in bash zsh fish; do
+        ${
+          if (stdenv.buildPlatform == stdenv.hostPlatform) then
+            "$out/bin/argo"
+          else
+            "${pkgsBuildBuild.argo-workflows}/bin/argo"
+        } completion $shell > argo.$shell
+        installShellCompletion argo.$shell
+      done
+    '';
 
   meta = {
     description = "Container native workflow engine for Kubernetes";
