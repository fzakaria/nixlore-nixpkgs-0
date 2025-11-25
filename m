From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] caddy: Add versionCheckHook
Date: Tue, 25 Nov 2025 15:14:06 +0000
Message-ID: <464956.patch.745126aeca27@nixpkgs.nixlore.dev>
In-Reply-To: <464956@nixpkgs.nixlore.dev>
References: <464956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464956/commits/745126aeca2776a5d7e967ad60bdaeb5bd3cba19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a985abbe85d7cb82f4ae6b1c17f06a5df952476)
---
 pkgs/by-name/ca/caddy/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 021d03c96ca1..28eca35284a2 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -5,10 +5,10 @@
   fetchFromGitHub,
   nixosTests,
   caddy,
-  testers,
   installShellFiles,
   stdenv,
   writableTmpDirAsHomeHook,
+  versionCheckHook,
 }:
 let
   version = "2.10.2";
@@ -75,15 +75,18 @@ buildGo125Module {
   passthru = {
     tests = {
       inherit (nixosTests) caddy;
-      version = testers.testVersion {
-        command = "${caddy}/bin/caddy version";
-        package = caddy;
-      };
       acme-integration = nixosTests.acme.caddy;
     };
     withPlugins = callPackage ./plugins.nix { inherit caddy; };
   };
 
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://caddyserver.com";
     description = "Fast and extensible multi-platform HTTP/1-2-3 web server with automatic HTTPS";
