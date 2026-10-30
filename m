From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kafkactl: 5.20.0 -> 5.21.0
Date: Fri, 30 Oct 2026 18:25:16 +0000
Message-ID: <581070.patch.bea8c7c8d9e8@nixpkgs.nixlore.dev>
In-Reply-To: <581070@nixpkgs.nixlore.dev>
References: <581070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581070/commits/bea8c7c8d9e862474f9025c95ee841d2b440548d
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.21.0 requires go >= 1.27.1 in go.mod, so build with buildGo127Module.

Changelog: https://github.com/deviceinsight/kafkactl/blob/v5.21.0/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ka/kafkactl/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/kafkactl/package.nix b/pkgs/by-name/ka/kafkactl/package.nix
index cf17328f73ea..8fa4fb8fcbf9 100644
--- a/pkgs/by-name/ka/kafkactl/package.nix
+++ b/pkgs/by-name/ka/kafkactl/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "kafkactl";
-  version = "5.20.0";
+  version = "5.21.0";
 
   src = fetchFromGitHub {
     owner = "deviceinsight";
     repo = "kafkactl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jO1tSNhG0Lq01QiwewU0C2Hnc7nSnML35ESqnQgb9Js=";
+    hash = "sha256-fx2LartpXQbfAvXbfJRBDbdGKTjAX/c9cJruS3/Qms0=";
   };
 
-  vendorHash = "sha256-CE0Ybb7XSZeCksf15IBpDa9o4rQvrUp0OkkaKLOIGig=";
+  vendorHash = "sha256-0Z2TmEFH24wETl8V4PaSuSmiUz63mmlsr2l3hMUnY9E=";
 
   doCheck = false;
 
