From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulnx: add nix-update-script
Date: Sun, 23 Aug 2026 12:01:33 +0000
Message-ID: <555722.patch.c16063842e2b@nixpkgs.nixlore.dev>
In-Reply-To: <555722@nixpkgs.nixlore.dev>
References: <555722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555722/commits/c16063842e2be202931c3f9a91ceb7eade971e6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulnx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vu/vulnx/package.nix b/pkgs/by-name/vu/vulnx/package.nix
index 294071e32397..5389fa78b6ac 100644
--- a/pkgs/by-name/vu/vulnx/package.nix
+++ b/pkgs/by-name/vu/vulnx/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -32,6 +33,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool to work with CVEs";
     homepage = "https://github.com/projectdiscovery/vulnx";
