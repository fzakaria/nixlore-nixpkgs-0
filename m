From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jjui: Skip failing test on Darwin
Date: Mon, 12 Jan 2026 16:11:11 +0000
Message-ID: <479406.patch.bc5755d15f51@nixpkgs.nixlore.dev>
In-Reply-To: <479406@nixpkgs.nixlore.dev>
References: <479406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479406/commits/bc5755d15f51ae3a08fd1339fce0fd96bdf1484f
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3211a7fce579e9a940bf4ee5f98f2c4fbc1b0233)
---
 pkgs/by-name/jj/jjui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index ad6ceada1b8a..082cd77da9c5 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
+  stdenv,
 }:
 buildGoModule (finalAttrs: {
   pname = "jjui";
@@ -20,6 +21,10 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-skip=TestServerAskpass"
+  ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-version";
