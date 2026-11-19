From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jx: fix build with Go 1.26
Date: Thu, 19 Nov 2026 10:57:53 +0000
Message-ID: <590355.patch.2b3298adc809@nixpkgs.nixlore.dev>
In-Reply-To: <590355@nixpkgs.nixlore.dev>
References: <590355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590355/commits/2b3298adc8094ce3f979c1ea9bf17f5e2c692e5a
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/jx/jx/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jx/jx/package.nix b/pkgs/by-name/jx/jx/package.nix
index a09f19b419fe..2176a461e2a7 100644
--- a/pkgs/by-name/jx/jx/package.nix
+++ b/pkgs/by-name/jx/jx/package.nix
@@ -1,13 +1,15 @@
 {
   stdenv,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   lib,
   nix-update-script,
-  go,
+  go_1_26,
 }:
 
-buildGoModule rec {
+# The vendored kube-openapi aliases json/v2, whose API changed in Go 1.27
+# https://github.com/kubernetes/kube-openapi/pull/616
+buildGo126Module rec {
   pname = "jx";
   version = "3.17.80";
 
@@ -28,7 +30,7 @@ buildGoModule rec {
     "-s"
     "-X github.com/jenkins-x/jx/pkg/cmd/version.Version=${version}"
     "-X github.com/jenkins-x/jx/pkg/cmd/version.Revision=${src.rev}"
-    "-X github.com/jenkins-x/jx/pkg/cmd/version.GoVersion=${go.version}"
+    "-X github.com/jenkins-x/jx/pkg/cmd/version.GoVersion=${go_1_26.version}"
     "-X github.com/jenkins-x/jx/pkg/cmd/version.GitTreeState=clean"
     "-X github.com/jenkins-x/jx/pkg/cmd/version.BuildDate=''"
   ];
