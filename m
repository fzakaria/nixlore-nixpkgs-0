From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rqbit: Add versionCheckHook
Date: Fri, 13 Feb 2026 22:21:38 +0000
Message-ID: <490240.patch.29027559f042@nixpkgs.nixlore.dev>
In-Reply-To: <490240@nixpkgs.nixlore.dev>
References: <490240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490240/commits/29027559f042b10fdbfc23e5430a1880787c6b45
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqbit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
index edac8459099c..ff5c516cbbb4 100644
--- a/pkgs/by-name/rq/rqbit/package.nix
+++ b/pkgs/by-name/rq/rqbit/package.nix
@@ -9,6 +9,7 @@
   nodejs,
   nix-update-script,
   nixosTests,
+  versionCheckHook,
 }:
 let
   pname = "rqbit";
@@ -63,6 +64,11 @@ rustPlatform.buildRustPackage {
 
   doCheck = false;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   passthru = {
     webui = rqbit-webui;
     updateScript = nix-update-script {
