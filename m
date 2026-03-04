From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.huggingface-hub: 1.4.1 -> 1.5.0
Date: Wed, 04 Mar 2026 20:48:48 +0000
Message-ID: <496691.patch.ea364022927a@nixpkgs.nixlore.dev>
In-Reply-To: <496691@nixpkgs.nixlore.dev>
References: <496691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496691/commits/ea364022927a6056b6a6c2d04e8edf0ef8a2e221
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/huggingface_hub/compare/v1.4.1...v1.5.0

Changelog: https://github.com/huggingface/huggingface_hub/releases/tag/v1.5.0
---
 .../python-modules/huggingface-hub/default.nix        | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index ea110609e84d..f27ff8c7af56 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -13,7 +13,6 @@
   httpx,
   packaging,
   pyyaml,
-  shellingham,
   tqdm,
   typer,
   typing-extensions,
@@ -35,21 +34,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huggingface-hub";
-  version = "1.4.1";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "huggingface_hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-At3FN+dplQ3L9B4vDZrEvREdwgepUvzWC7yeU6L5XY8=";
+    hash = "sha256-XuqZvTu3DuncGpRWXipxtDLY2alY7QVm89ZmpgTdfVo=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "typer-slim" "typer"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -59,7 +53,6 @@ buildPythonPackage (finalAttrs: {
     httpx
     packaging
     pyyaml
-    shellingham
     tqdm
     typer
     typing-extensions
