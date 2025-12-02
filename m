From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deltachat-rpc-server: run versionCheckHook
Date: Tue, 02 Dec 2025 19:27:43 +0000
Message-ID: <467238.patch.03856cac86eb@nixpkgs.nixlore.dev>
In-Reply-To: <467238@nixpkgs.nixlore.dev>
References: <467238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467238/commits/03856cac86ebbc377e1096ab02d2950c29edc8b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9fa7b8f1839c2745fac509a56db7451e3b4f5dbd)
---
 pkgs/by-name/de/deltachat-rpc-server/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/de/deltachat-rpc-server/package.nix b/pkgs/by-name/de/deltachat-rpc-server/package.nix
index 4a0f148ff442..1f4d65648074 100644
--- a/pkgs/by-name/de/deltachat-rpc-server/package.nix
+++ b/pkgs/by-name/de/deltachat-rpc-server/package.nix
@@ -2,6 +2,7 @@
   rustPlatform,
   libdeltachat,
   pkg-config,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage {
@@ -29,6 +30,12 @@ rustPlatform.buildRustPackage {
 
   doCheck = false;
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   meta = libdeltachat.meta // {
     description = "Delta Chat RPC server exposing JSON-RPC core API over standard I/O";
     mainProgram = "deltachat-rpc-server";
