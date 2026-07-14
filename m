From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.lg-rs232-tv: fix version metadata
Date: Tue, 14 Jul 2026 15:39:46 +0000
Message-ID: <541843.patch.3df278795e3a@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/3df278795e3a9cef12cbea0b4c3bee630aae4503
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lg-rs232-tv/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/lg-rs232-tv/default.nix b/pkgs/development/python-modules/lg-rs232-tv/default.nix
index 0b259670027d..ee78cae64c73 100644
--- a/pkgs/development/python-modules/lg-rs232-tv/default.nix
+++ b/pkgs/development/python-modules/lg-rs232-tv/default.nix
@@ -5,6 +5,7 @@
   uv-build,
   serialx,
   aiowebostv,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-timeout,
   pytestCheckHook,
@@ -27,6 +28,8 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "uv_build>=0.8.4,<0.9.0" "uv_build"
   '';
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ uv-build ];
 
   dependencies = [ serialx ];
