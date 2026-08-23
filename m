From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gx-go: fix version; enable structuredAttrs, version check
Date: Sun, 23 Aug 2026 02:44:39 +0000
Message-ID: <555593.patch.b18f1a38680d@nixpkgs.nixlore.dev>
In-Reply-To: <555593@nixpkgs.nixlore.dev>
References: <555593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555593/commits/b18f1a38680d019d27bb484301c2bcb1dd58e73b
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gx/gx-go/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gx/gx-go/package.nix b/pkgs/by-name/gx/gx-go/package.nix
index a068aff0a96e..1575c4dd6bca 100644
--- a/pkgs/by-name/gx/gx-go/package.nix
+++ b/pkgs/by-name/gx/gx-go/package.nix
@@ -2,11 +2,14 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule {
   pname = "gx-go";
-  version = "unstable-2020-03-03";
+  version = "1.9.0-unstable-2020-03-03";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "whyrusleeping";
@@ -22,6 +25,12 @@ buildGoModule {
     "-w"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  preVersionCheck = ''
+    export version="1.9.0"
+  '';
+
   meta = {
     description = "Tool for importing go packages into gx";
     mainProgram = "gx-go";
