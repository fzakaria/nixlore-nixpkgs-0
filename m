From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paisa: add patch for CVE-2026-116067
Date: Mon, 26 Oct 2026 11:39:37 +0000
Message-ID: <579187.patch.c4ddd25d189e@nixpkgs.nixlore.dev>
In-Reply-To: <579187@nixpkgs.nixlore.dev>
References: <579187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579187/commits/c4ddd25d189e2b864a5432784d0659f659d8c9f0
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Path traversal in the Editor and Sheet API allowed an attacker to access
arbitrary files on the host system and deleting backups outside the
journal / sheets directory.

Applies upstream commit
https://github.com/ananthakumaran/paisa/commit/035949351f7c0d0f90ecf767aa1e28b4d5a0ae31
which fixes the issue and is already included in paisa v0.7.8 on master.

https://github.com/ananthakumaran/paisa/issues/420

Not-cherry-picked-because: Unstable has paisa 0.7.8 with the fix.
---
 pkgs/by-name/pa/paisa/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
index a5379f97e915..7cd7d4103245 100644
--- a/pkgs/by-name/pa/paisa/package.nix
+++ b/pkgs/by-name/pa/paisa/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   buildNpmPackage,
+  fetchpatch,
   fetchFromGitHub,
   nodejs_22,
   versionCheckHook,
@@ -32,6 +33,14 @@ buildGoModule (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash = "sha256-GuD0X1Im8pc8arVX/c2KMBZwp/yXyaqPnRObvPe4G5c=";
   };
+  patches = [
+    # https://github.com/ananthakumaran/paisa/issues/420
+    (fetchpatch {
+      name = "CVE-2026-116067.patch";
+      url = "https://github.com/ananthakumaran/paisa/commit/035949351f7c0d0f90ecf767aa1e28b4d5a0ae31.patch";
+      hash = "sha256-zscWvcjFOajwYloDIy2sHLuh3QDIODP7/wNx9ayJraw=";
+    })
+  ];
 
   subPackages = [ "." ];
 
