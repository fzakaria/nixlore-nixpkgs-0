From: "Jan Votava" <votava@deployment.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timoni: 0.31.0 -> 0.34.0
Date: Thu, 24 Sep 2026 05:47:41 +0000
Message-ID: <566399.patch.2ed413835da0@nixpkgs.nixlore.dev>
In-Reply-To: <566399@nixpkgs.nixlore.dev>
References: <566399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566399/commits/2ed413835da02adabce4834dfefe854d6ca7bb4a
X-GitHub-Login: janvotava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to buildGoLatestModule since go.mod now requires Go 1.27.
---
 pkgs/by-name/ti/timoni/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/timoni/package.nix b/pkgs/by-name/ti/timoni/package.nix
index 155238288146..47b65427035e 100644
--- a/pkgs/by-name/ti/timoni/package.nix
+++ b/pkgs/by-name/ti/timoni/package.nix
@@ -1,25 +1,26 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+# Requires Go 1.27; switch back to buildGoModule once the default is updated.
+buildGo127Module (finalAttrs: {
   pname = "timoni";
-  version = "0.31.0";
+  version = "0.34.0";
 
   src = fetchFromGitHub {
     owner = "stefanprodan";
     repo = "timoni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Is5IRJhzHcPv5pQ76CqiFSuEWO642BS36E6W1qckB9k=";
+    hash = "sha256-PJZow1tS/WU7dKQpQF3sWrL2jilffAMq3w0Gfku8i/8=";
   };
 
-  vendorHash = "sha256-kqmFRvVfohVBKeC1T13LVqX3AAbJT3aABhkMkLjFzAA=";
+  vendorHash = "sha256-cubKaujkC6pK34aHRKR4Oa85FVDA/DCae4CLLT8yZlA=";
 
   subPackages = [ "cmd/timoni" ];
   nativeBuildInputs = [ installShellFiles ];
