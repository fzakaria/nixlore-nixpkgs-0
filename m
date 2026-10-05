From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.loompy: structuredAttrs
Date: Mon, 05 Oct 2026 21:15:14 +0000
Message-ID: <570631.patch.ae690bcc65cb@nixpkgs.nixlore.dev>
In-Reply-To: <570631@nixpkgs.nixlore.dev>
References: <570631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570631/commits/ae690bcc65cb917de01ae90c491d96d9503b156a
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loompy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/loompy/default.nix b/pkgs/development/python-modules/loompy/default.nix
index a80297af8de9..5b0e789519a3 100644
--- a/pkgs/development/python-modules/loompy/default.nix
+++ b/pkgs/development/python-modules/loompy/default.nix
@@ -17,6 +17,8 @@ let
     version = "3.0.8";
     pyproject = true;
 
+    __structuredAttrs = true;
+
     src = fetchPypi {
       inherit (finalAttrs) pname version;
       hash = "sha256-wfSNC/Iaorve7iGgV3VTy6lgnZQ118MraHaGu7WGnKc=";
@@ -49,7 +51,7 @@ let
     pythonImportsCheck = [ "loompy" ];
 
     meta = {
-      changelog = "https://github.com/linnarsson-lab/loompy/releases";
+      changelog = "https://github.com/linnarsson-lab/loompy/releases/tag/${finalAttrs.version}";
       description = "Python implementation of the Loom file format";
       homepage = "https://github.com/linnarsson-lab/loompy";
       license = lib.licenses.bsd2;
