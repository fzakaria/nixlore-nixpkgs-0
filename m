From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-lang: 1.18.0 -> 1.19.0
Date: Mon, 02 Nov 2026 09:57:45 +0000
Message-ID: <582170.patch.8c9803332913@nixpkgs.nixlore.dev>
In-Reply-To: <582170@nixpkgs.nixlore.dev>
References: <582170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582170/commits/8c98033329133f6dff6b5a056b0516f01d23b6ea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/warp/compare/v1.18.0...v1.19.0

Changelog: https://github.com/NVIDIA/warp/blob/v1.19.0/CHANGELOG.md
---
 pkgs/development/python-modules/warp-lang/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index d99f1e2c3530..034ffcd1e811 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -45,19 +45,14 @@ let
 in
 buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "warp-lang";
-  version = "1.18.0";
+  version = "1.19.0";
   pyproject = true;
 
-  # TODO(@connorbaker): Some CUDA setup hook is failing when __structuredAttrs is false,
-  # causing a bunch of missing math symbols (like expf) when linking against the static library
-  # provided by NVCC.
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RAgOW3tXaO+OHAAW1Kq8dTvHCgSBgY0AOQpSSxRtWbc=";
+    hash = "sha256-I5x5dx5N1QdRVHHJ18lYC+FObpT/oTzAWuHhA3FE+Sw=";
   };
 
   postPatch = ''
