From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.docling-slim: use pytest-xdist to half test time
Date: Wed, 12 Aug 2026 23:06:22 +0000
Message-ID: <552055.patch.2ef1b3763c96@nixpkgs.nixlore.dev>
In-Reply-To: <552055@nixpkgs.nixlore.dev>
References: <552055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552055/commits/2ef1b3763c962665844d8e695971cfc2f05dc7da
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine this speeds up tests from ~147s to ~71s.
---
 pkgs/development/python-modules/docling-slim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/docling-slim/default.nix b/pkgs/development/python-modules/docling-slim/default.nix
index 368a0e9cf5a5..8ab9c98d5f45 100644
--- a/pkgs/development/python-modules/docling-slim/default.nix
+++ b/pkgs/development/python-modules/docling-slim/default.nix
@@ -87,6 +87,7 @@
   # tests
   ffmpeg-headless,
   gitMinimal,
+  pytest-xdist,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -283,6 +284,7 @@ buildPythonPackage (finalAttrs: {
     openpyxl
     pylatexenc
     pypdfium2
+    pytest-xdist
     pytestCheckHook
     python-docx
     python-pptx
