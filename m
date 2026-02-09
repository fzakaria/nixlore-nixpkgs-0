From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-viewer: 3.23 -> 3.25
Date: Mon, 09 Feb 2026 17:31:05 +0000
Message-ID: <488804.patch.72926febaadb@nixpkgs.nixlore.dev>
In-Reply-To: <488804@nixpkgs.nixlore.dev>
References: <488804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488804/commits/72926febaadbf6abf53f4df22cf87f3c0f5ee6a6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arunsivaramanneo/gpu-viewer/compare/v3.23...v3.25

Changelog: https://github.com/arunsivaramanneo/GPU-Viewer/releases/tag/v3.25
---
 pkgs/by-name/gp/gpu-viewer/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index e0c99a8a4799..a801962bcf89 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -29,16 +29,26 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gpu-viewer";
-  version = "3.23";
+  version = "3.25";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "arunsivaramanneo";
     repo = "gpu-viewer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+x+e/GCNBpZTpExVwY6gm+/20pU5dg34+qMQIDWEf0E=";
+    hash = "sha256-a5CDj7WTzIQ8xggn0hD70AFYhrp2GiroKA9+vSg8UFQ=";
   };
 
+  # Fixes:
+  # data/meson.build:16:0: ERROR: File ../Images/OpenCL.png does not exist.
+  # Patch submitted upstream: https://github.com/arunsivaramanneo/GPU-Viewer/pull/102
+  postPatch = ''
+    substituteInPlace data/meson.build \
+      --replace-fail \
+        "../Images/OpenCL.png" \
+        "../Images/OpenCL.svg"
+  '';
+
   nativeBuildInputs = [
     gobject-introspection
     meson
