From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] http-scanner: fix darwin sandbox tests and unbreak
Date: Wed, 02 Dec 2026 03:16:22 +0000
Message-ID: <596391.patch.9422ae9f3588@nixpkgs.nixlore.dev>
In-Reply-To: <596391@nixpkgs.nixlore.dev>
References: <596391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596391/commits/9422ae9f3588f3954301d868d67702ae2b212022
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/ht/http-scanner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/http-scanner/package.nix b/pkgs/by-name/ht/http-scanner/package.nix
index 84b6028a5d4e..e24019695aee 100644
--- a/pkgs/by-name/ht/http-scanner/package.nix
+++ b/pkgs/by-name/ht/http-scanner/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -24,6 +23,8 @@ buildGoModule (finalAttrs: {
     "-X=github.com/aymaneallaoui/kafka-http-scanner/pkg/utils.Version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "HTTP security vulnerability scanner that detects a wide range of web application vulnerabilities";
     homepage = "https://github.com/aymaneallaoui/kafka-http-scanner";
@@ -31,6 +32,5 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "http-scanner";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
