From: "Andrew Scott" <3648487+ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scmpuff: 0.6.0 -> 0.7.0
Date: Mon, 05 Oct 2026 09:13:48 +0000
Message-ID: <570445.patch.d19f7ecd0d42@nixpkgs.nixlore.dev>
In-Reply-To: <570445@nixpkgs.nixlore.dev>
References: <570445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570445/commits/d19f7ecd0d423e1d58ff7cdd706831ed1774856f
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scmpuff/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scmpuff/package.nix b/pkgs/by-name/sc/scmpuff/package.nix
index 3a012c643cbc..ee013caf46f4 100644
--- a/pkgs/by-name/sc/scmpuff/package.nix
+++ b/pkgs/by-name/sc/scmpuff/package.nix
@@ -2,21 +2,30 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  gitMinimal,
   versionCheckHook,
+  which,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "scmpuff";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "mroth";
     repo = "scmpuff";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-c8F7BgjbR/w2JH8lE2t93s8gj6cWbTQGIkgYTQp9R3U=";
+    hash = "sha256-PrnZYk0moWH46AT5njQPk7kVOQaktwVbOGMAX307tyY=";
   };
 
-  vendorHash = "sha256-7xSMToc5rlxogS0N9H6siauu8i33zUA5/omqXAszDOg=";
+  vendorHash = "sha256-Uu3tZhIoYPq4QWc63Y5cPNa+MZtFklwuZyUc0CJLlXc=";
+
+  preCheck = ''
+    substituteInPlace \
+      internal/cmd/inits/data/status_shortcuts.sh \
+      internal/cmd/inits/data/status_shortcuts.fish \
+      --replace-fail /usr/bin/env env
+  '';
 
   ldflags = [
     "-s"
@@ -29,6 +38,11 @@ buildGoModule (finalAttrs: {
     "-X main.treeState=clean"
   ];
 
+  nativeCheckInputs = [
+    gitMinimal
+    which
+  ];
+
   strictDeps = true;
 
   doInstallCheck = true;
