From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.construct-classes: relax uv-build constraint
Date: Thu, 24 Jul 2025 08:48:08 +0000
Message-ID: <427999.patch.c6f90f4d5e90@nixpkgs.nixlore.dev>
In-Reply-To: <427999@nixpkgs.nixlore.dev>
References: <427999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427999/commits/c6f90f4d5e90b08f187b80e080345e49c32230f6
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/construct-classes/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/construct-classes/default.nix b/pkgs/development/python-modules/construct-classes/default.nix
index 364875e320cd..a0e106db43da 100644
--- a/pkgs/development/python-modules/construct-classes/default.nix
+++ b/pkgs/development/python-modules/construct-classes/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.13,<0.10.0" "uv_build"
+  '';
+
   build-system = [ uv-build ];
 
   dependencies = [ construct ];
