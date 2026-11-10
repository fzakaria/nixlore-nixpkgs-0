From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.pylibjpeg-data: fix updateScript, src is a pinned rev
Date: Tue, 10 Nov 2026 03:33:48 +0000
Message-ID: <585891.patch.b4a2e7ea5c0d@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/b4a2e7ea5c0de3804aa149aaaa30d501fafae698
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/pylibjpeg-data/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pylibjpeg-data/default.nix b/pkgs/development/python-modules/pylibjpeg-data/default.nix
index ac3af86075a4..910ca262ed17 100644
--- a/pkgs/development/python-modules/pylibjpeg-data/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-data/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
   flit-core,
 }:
 
@@ -27,6 +28,8 @@ buildPythonPackage {
     "ljdata.jpg"
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "JPEG and DICOM data used for testing pylibjpeg";
     homepage = "https://github.com/pydicom/pylibjpeg-data";
