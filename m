From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfding: 1.14.0 -> 1.14.1
Date: Sun, 25 Oct 2026 02:56:35 +0000
Message-ID: <578610.patch.a60e4f3139a5@nixpkgs.nixlore.dev>
In-Reply-To: <578610@nixpkgs.nixlore.dev>
References: <578610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578610/commits/a60e4f3139a5b09a4112545a58af6eaa623e26f5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/mrmn/PdfDing/compare/v1.14.0...v1.14.1
Changelog: https://codeberg.org/mrmn/PdfDing/releases/tag/v1.14.1

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/pd/pdfding/frontend.nix | 2 +-
 pkgs/by-name/pd/pdfding/package.nix  | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdfding/frontend.nix b/pkgs/by-name/pd/pdfding/frontend.nix
index 768626d08162..8bb0b0c768cd 100644
--- a/pkgs/by-name/pd/pdfding/frontend.nix
+++ b/pkgs/by-name/pd/pdfding/frontend.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "pdfding-${finalAttrs.version}-npm-deps";
-    hash = "sha256-1Yf6jEKB9a1nRAmeHj7hhnDlMPzKCz3ufp0thgGnGtQ=";
+    hash = "sha256-UMRr+G2E0fZtEq23BrJaewRxA+T8M16KJzt1SyL4f88=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index 35ed4d2a3921..0541f84a892a 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -12,12 +12,12 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "pdfding";
-  version = "1.14.0";
+  version = "1.14.1";
   src = fetchFromCodeberg {
     owner = "mrmn";
     repo = "PdfDing";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yxDN6aFYRdrpDV7AdKeam1ZUcs5GTXU1fLaOHB7Mx8c=";
+    hash = "sha256-qy/8gn1dj2+eY445nBCSPD64tJvDIoKzGe33ofOWfu0=";
   };
   pyproject = true;
 
@@ -26,6 +26,9 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   # remove supervisor from dependencies, we use systemd
   postPatch = ''
     sed -i 's/supervisor.*$//' pyproject.toml
+
+    substituteInPlace pdfding/pdf/tasks.py \
+      --replace-fail "file_path.unlink()" "file_path.unlink(missing_ok=True)"
   '';
 
   dependencies =
