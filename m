From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbacl: 1.14 -> 1.14.1
Date: Tue, 24 Nov 2026 18:13:06 +0000
Message-ID: <592666.patch.8a2afbdf7001@nixpkgs.nixlore.dev>
In-Reply-To: <592666@nixpkgs.nixlore.dev>
References: <592666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592666/commits/8a2afbdf7001eafde4e95424e7651dcb9fdfe797
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/db/dbacl/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/db/dbacl/package.nix b/pkgs/by-name/db/dbacl/package.nix
index 03e54d513102..a91f683239ba 100644
--- a/pkgs/by-name/db/dbacl/package.nix
+++ b/pkgs/by-name/db/dbacl/package.nix
@@ -2,22 +2,35 @@
   fetchurl,
   lib,
   stdenv,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dbacl";
-  version = "1.14";
+  version = "1.14.1";
 
   src = fetchurl {
-    url = "https://www.lbreyer.com/gpl/dbacl-${finalAttrs.version}.tar.gz";
-    sha256 = "0224g6x71hyvy7jikfxmgcwww1r5lvk0jx36cva319cb9nmrbrq7";
+    url = "mirror://sourceforge/project/dbacl/dbacl/${finalAttrs.version}/dbacl-${finalAttrs.version}.tar.gz";
+    hash = "sha256-/w37Z2guhjscMlCsxEHOd8AzubIdjoeT5VtiLkIAWr0=";
   };
 
+  # The build uses -std=c99, which hides POSIX declarations such as strdup and locale_t
+  env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
+    description = "Digramic Bayesian classifier for text recognition";
     homepage = "https://dbacl.sourceforge.net/";
     longDescription = "a digramic Bayesian classifier for text recognition.";
     maintainers = with lib.maintainers; [ kamadorueda ];
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
+    mainProgram = "dbacl";
   };
 })
