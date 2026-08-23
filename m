From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] httpx: add nix-update-script
Date: Sun, 23 Aug 2026 08:41:21 +0000
Message-ID: <555675.patch.574e1266eb0a@nixpkgs.nixlore.dev>
In-Reply-To: <555675@nixpkgs.nixlore.dev>
References: <555675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555675/commits/574e1266eb0a0393e24578acde394b2f26f12c1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ht/httpx/package.nix b/pkgs/by-name/ht/httpx/package.nix
index 322975926d8c..4ade519f7de6 100644
--- a/pkgs/by-name/ht/httpx/package.nix
+++ b/pkgs/by-name/ht/httpx/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -33,6 +34,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "-version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fast and multi-purpose HTTP toolkit";
     longDescription = ''
