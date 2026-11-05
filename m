From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tuya-device-handlers: 0.0.31 -> 0.0.34
Date: Thu, 05 Nov 2026 01:05:31 +0000
Message-ID: <583415.patch.dbc3b745baea@nixpkgs.nixlore.dev>
In-Reply-To: <583415@nixpkgs.nixlore.dev>
References: <583415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583415/commits/dbc3b745baea93f7f566b4507f0d3c1698ead26e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/tuya-device-handlers/compare/v0.0.31...v0.0.34

Changelog: https://github.com/home-assistant-libs/tuya-device-handlers/releases/tag/v0.0.34
---
 .../python-modules/tuya-device-handlers/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tuya-device-handlers/default.nix b/pkgs/development/python-modules/tuya-device-handlers/default.nix
index 63ea83f189ee..ceee4429c31e 100644
--- a/pkgs/development/python-modules/tuya-device-handlers/default.nix
+++ b/pkgs/development/python-modules/tuya-device-handlers/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  uv-build,
   pyprojectVersionPatchHook,
   tuya-device-sharing-sdk,
   pytestCheckHook,
@@ -11,21 +11,26 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tuya-device-handlers";
-  version = "0.0.31";
+  version = "0.0.34";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "tuya-device-handlers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p9/PVw4QgVvqFKGJw/xQihBSbwxBVvErPaXvVyjm0z4=";
+    hash = "sha256-0O3v43Veqxvnwt5bSJ9ZkLjE5TmNWljNOOO1Srd4NBs=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.13,<0.14' uv_build
+  '';
+
   nativeBuildInputs = [
     pyprojectVersionPatchHook
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
 
   dependencies = [ tuya-device-sharing-sdk ];
 
