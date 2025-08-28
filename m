From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sshwifty: add NixOS test
Date: Thu, 28 Aug 2025 09:24:49 +0000
Message-ID: <437851.patch.e758231d105d@nixpkgs.nixlore.dev>
In-Reply-To: <437851@nixpkgs.nixlore.dev>
References: <437851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437851/commits/e758231d105d441f37b661e77e96cfca4ed3a043
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ss/sshwifty/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
index fd9ac10b25f2..934fc1a2186e 100644
--- a/pkgs/by-name/ss/sshwifty/package.nix
+++ b/pkgs/by-name/ss/sshwifty/package.nix
@@ -4,6 +4,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   versionCheckHook,
+  nixosTests,
   nix-update-script,
   go_1_25,
 }:
@@ -52,7 +53,10 @@ buildGo125Module (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = { inherit (nixosTests) sshwifty; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "WebSSH & WebTelnet client";
