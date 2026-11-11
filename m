From: "Qyriad" <qyriad@qyriad.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sacad: add missing aws-lc dependency, fixing build failure
Date: Wed, 11 Nov 2026 14:29:29 +0000
Message-ID: <586748.patch.55a23d029dda@nixpkgs.nixlore.dev>
In-Reply-To: <586748@nixpkgs.nixlore.dev>
References: <586748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586748/commits/55a23d029dda00633a80b97852b8a8bd16058a7f
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build was broken after #537108.

Tracking issue: #570938
---
 pkgs/by-name/sa/sacad/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sa/sacad/package.nix b/pkgs/by-name/sa/sacad/package.nix
index b9dd882e928a..93a4e972a5b1 100644
--- a/pkgs/by-name/sa/sacad/package.nix
+++ b/pkgs/by-name/sa/sacad/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +19,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-39xtrZbTZPsNQ7rvgftaH6kSPF/qjQMzwuAmbj47j08=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
   # Tests require internet connection.
   doCheck = false;
 
