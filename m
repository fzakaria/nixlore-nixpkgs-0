From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sydbox: add drv flags and static test
Date: Tue, 24 Nov 2026 15:00:56 +0000
Message-ID: <592611.patch.b606c9edd777@nixpkgs.nixlore.dev>
In-Reply-To: <592611@nixpkgs.nixlore.dev>
References: <592611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592611/commits/b606c9edd7776dea9aa1a487b68486e465a3077b
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 209d0790caac..1d8f45c70539 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -9,9 +9,14 @@
   rustPlatform,
   scdoc,
   versionCheckHook,
+  pkgsStatic,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+  strictDeps = true;
+
   pname = "sydbox";
   version = "3.60.0";
 
@@ -111,6 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
+  passthru.tests.static = pkgsStatic.sydbox;
 
   meta = {
     description = "Seccomp-based application sandbox";
