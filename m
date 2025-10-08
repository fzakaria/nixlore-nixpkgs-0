From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.docling-parse: relax cmake build dependency
Date: Wed, 08 Oct 2025 08:31:37 +0000
Message-ID: <449821.patch.92d37b020828@nixpkgs.nixlore.dev>
In-Reply-To: <449821@nixpkgs.nixlore.dev>
References: <449821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449821/commits/92d37b020828dd2aed409a0186291cb23fa1995d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-parse/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 8bf765c20e41..6f4ec7aeeaa1 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -33,6 +33,13 @@ buildPythonPackage rec {
     hash = "sha256-8eHYMvfjPuGgrgrlqEh061ug+yer+1nQLbeDR1dQu68=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"cmake>=3.27.0,<4.0.0"' \
+        '"cmake>=3.27.0"'
+  '';
+
   dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
