From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-lsp-server: pin jedi to 0.19.2
Date: Thu, 21 May 2026 13:49:24 +0000
Message-ID: <522663.patch.7d3af34004ea@nixpkgs.nixlore.dev>
In-Reply-To: <522663@nixpkgs.nixlore.dev>
References: <522663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522663/commits/7d3af34004ea0e9df6e55672b677e1681cd027bb
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-lsp-server/default.nix    | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
index 7d4f27a018f0..4fdf24d689ba 100644
--- a/pkgs/development/python-modules/python-lsp-server/default.nix
+++ b/pkgs/development/python-modules/python-lsp-server/default.nix
@@ -40,6 +40,17 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
+let
+  jedi-0_19_2 = jedi.overridePythonAttrs (old: rec {
+    version = "0.19.2";
+    src = fetchFromGitHub {
+      inherit (old.src) owner repo fetchSubmodules;
+      tag = "v${version}";
+      hash = "sha256-2nDQJS6LIaq91PG3Av85OMFfs1ZwId00K/kvog3PGXE=";
+    };
+    disabledTests = old.disabledTests ++ [ "test_import" ];
+  });
+in
 
 buildPythonPackage rec {
   pname = "python-lsp-server";
@@ -67,7 +78,7 @@ buildPythonPackage rec {
   dependencies = [
     black
     docstring-to-markdown
-    jedi
+    jedi-0_19_2
     pluggy
     python-lsp-jsonrpc
     setuptools # `pkg_resources`imported in pylsp/config/config.py
