From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctags-lsp: 0.10.2 -> 0.11.0
Date: Mon, 24 Aug 2026 03:29:58 +0000
Message-ID: <555931.patch.bb5db0c3d54b@nixpkgs.nixlore.dev>
In-Reply-To: <555931@nixpkgs.nixlore.dev>
References: <555931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555931/commits/bb5db0c3d54b1f3bdd1e57d479fdc85b8e23ae5a
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `nativeCheckInputs` to include `universal-ctags` needed for the following tests:
-       "TestInitializeLSPRequest"
-       "TestInitializeRootSelection"
-       "TestDidOpenSetsRootURIFromMarker"
-       "TestDidOpenRootlessWithoutMarker"
-       "TestDidOpenRootlessOutsideWorkspace"
-       "TestScanWorkspaceExplicitTagfile"
---
 pkgs/by-name/ct/ctags-lsp/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ct/ctags-lsp/package.nix b/pkgs/by-name/ct/ctags-lsp/package.nix
index 02e7e5fbb8c7..43f45e98c655 100644
--- a/pkgs/by-name/ct/ctags-lsp/package.nix
+++ b/pkgs/by-name/ct/ctags-lsp/package.nix
@@ -11,17 +11,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ctags-lsp";
-  version = "0.10.2";
+  version = "0.11.0";
   vendorHash = null;
 
   src = fetchFromGitHub {
     owner = "netmute";
     repo = "ctags-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8cknVcXIuV7mmRMm87jn2l3qrfaY3CGzCZ0VW5Vb9xk=";
+    hash = "sha256-9VKXdffK46gl7MLN1kpSpQRIoJzu4nTS9C1r//qsOuo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
+  nativeCheckInputs = [ universal-ctags ];
 
   ldflags = [
     "-s"
