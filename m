From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepwave: fix build
Date: Sat, 10 Oct 2026 00:17:14 +0000
Message-ID: <572294.patch.8a48ad4a4d54@nixpkgs.nixlore.dev>
In-Reply-To: <572294@nixpkgs.nixlore.dev>
References: <572294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572294/commits/8a48ad4a4d54c03c0da5af92037b3cda03c106e3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `pyprojectVersionPatchHook` to patch the incorrect version in
`pyproject.toml` in order to make `pythonMetadataCheckPhase` pass.

Hydra: https://hydra.nixos.org/build/347236462
---
 pkgs/development/python-modules/deepwave/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
index f8a212f99688..8c6f561dde13 100644
--- a/pkgs/development/python-modules/deepwave/default.nix
+++ b/pkgs/development/python-modules/deepwave/default.nix
@@ -9,6 +9,7 @@
 
   # nativeBuildInputs
   cmake,
+  pyprojectVersionPatchHook,
 
   # dependencies
   torch,
@@ -38,6 +39,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pyprojectVersionPatchHook
   ];
   dontUseCmakeConfigure = true;
 
