From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-csp-collector: 0.0.23 -> 0.0.24
Date: Mon, 26 Oct 2026 09:42:00 +0000
Message-ID: <579158.patch.6f8d2ddd3eb9@nixpkgs.nixlore.dev>
In-Reply-To: <579158@nixpkgs.nixlore.dev>
References: <579158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579158/commits/6f8d2ddd3eb947091f03e0628195011eb8970bff
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jacobbednarz/go-csp-collector/compare/v0.0.23...v0.0.24

Changelog: https://github.com/jacobbednarz/go-csp-collector/blob/v0.0.24/CHANGELOG.md
---
 pkgs/by-name/go/go-csp-collector/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/go-csp-collector/package.nix b/pkgs/by-name/go/go-csp-collector/package.nix
index b1e1ee34d1b6..bb4f6aedc485 100644
--- a/pkgs/by-name/go/go-csp-collector/package.nix
+++ b/pkgs/by-name/go/go-csp-collector/package.nix
@@ -1,28 +1,27 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
   nixosTests,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "go-csp-collector";
-  version = "0.0.23";
+  version = "0.0.24";
 
   src = fetchFromGitHub {
     owner = "jacobbednarz";
     repo = "go-csp-collector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ph9iaM80SUVUM64eqkHxrxWk7yRx6uJUKsq1gxUga1c=";
+    hash = "sha256-j5oYcH0u0/Et5235GVQVxor2HqUX3mfE0ALe2jn/OW0=";
   };
 
-  vendorHash = "sha256-gto2lD3atZTy5QMECarLBWQR7Z1bBlFAoJtJYrzg7bY=";
+  vendorHash = "sha256-IxUhINd7nRMppbGRaZuJi6SiOdeTOmkEIcBddY5s4Oc=";
 
   ldflags = [
     "-s"
-    "-w"
     "-X main.Rev=${finalAttrs.version}"
   ];
 
