From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3.pkgs.jedi-language-server: use writableTmpDirAsHomeHook
Date: Fri, 07 Nov 2025 02:35:59 +0000
Message-ID: <459340.patch.26bc2dc444fb@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340/commits/26bc2dc444fb8424e1661a017a164e631086125e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jedi-language-server/default.nix         | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index 9d468fcd8cc0..bc163b53b462 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -19,6 +19,7 @@
   pytestCheckHook,
   pyhamcrest,
   python-lsp-jsonrpc,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -51,12 +52,9 @@ buildPythonPackage rec {
     pytestCheckHook
     pyhamcrest
     python-lsp-jsonrpc
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    HOME="$(mktemp -d)"
-  '';
-
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/pappasam/jedi-language-server/issues/313
     "test_publish_diagnostics_on_change"
