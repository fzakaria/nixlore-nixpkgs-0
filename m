From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nuclei: add nix-update-script
Date: Fri, 18 Sep 2026 10:05:29 +0000
Message-ID: <564536.patch.7b85c3d3e31f@nixpkgs.nixlore.dev>
In-Reply-To: <564536@nixpkgs.nixlore.dev>
References: <564536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564536/commits/7b85c3d3e31f636e196b9b5813f931332d5a4cc1
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d044e385e234ba3bccecd250bd8f883df1e4b6c)
---
 pkgs/by-name/nu/nuclei/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nu/nuclei/package.nix b/pkgs/by-name/nu/nuclei/package.nix
index e5592ed7020d..11c08f966301 100644
--- a/pkgs/by-name/nu/nuclei/package.nix
+++ b/pkgs/by-name/nu/nuclei/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -35,6 +36,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "-version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool for configurable targeted scanning";
     longDescription = ''
