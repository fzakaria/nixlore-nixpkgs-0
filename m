From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-stubs: relax uv-build version constraint
Date: Wed, 25 Feb 2026 13:50:15 +0000
Message-ID: <494035.patch.063f4d05377f@nixpkgs.nixlore.dev>
In-Reply-To: <494035@nixpkgs.nixlore.dev>
References: <494035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494035/commits/063f4d05377fda3ddcdf2c71d4a0a9b3fd8e2502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-stubs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-stubs/default.nix b/pkgs/development/python-modules/django-stubs/default.nix
index 575840c15ca3..d601c1a6063b 100644
--- a/pkgs/development/python-modules/django-stubs/default.nix
+++ b/pkgs/development/python-modules/django-stubs/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage rec {
     hash = "sha256-42FluS2fmfgj4qk2u+Z/7TGhXY4WKUc0cI00go6rnGc=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.9,<0.10.0" "uv_build>=0.9.9"
+  '';
+
   build-system = [ uv-build ];
 
   dependencies = [
