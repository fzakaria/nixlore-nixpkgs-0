From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nixl: fix build
Date: Fri, 31 Jul 2026 21:52:42 +0000
Message-ID: <547908.patch.f107d397fd3d@nixpkgs.nixlore.dev>
In-Reply-To: <547908@nixpkgs.nixlore.dev>
References: <547908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547908/commits/f107d397fd3d1c62b5ebce0be10ef618b4d8b4f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wheel installs as `nixl_cu{12,13}` (CUDA variant), so there is no `nixl`
`.dist-info` for `pythonMetadataCheckPhase` to find. Skip that check.
---
 pkgs/development/python-modules/nixl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/nixl/default.nix b/pkgs/development/python-modules/nixl/default.nix
index 96eeef4f6033..9430aa850c5e 100644
--- a/pkgs/development/python-modules/nixl/default.nix
+++ b/pkgs/development/python-modules/nixl/default.nix
@@ -82,6 +82,10 @@ buildPythonPackage.override { inherit (nixl) stdenv; } (finalAttrs: {
   # No tests we can run in the sandbox
   doCheck = false;
 
+  # The wheel installs as `nixl_cu{12,13}`, while the plain `nixl` module is a metadata-less shim
+  # (see postInstall), so there is no `nixl` .dist-info to check.
+  dontCheckPythonMetadata = true;
+
   meta = nixl.meta // {
     description = "Python API for nixl";
   };
