From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.django-bootstrap4: fix build with uv_build 0.9.0
Date: Tue, 07 Oct 2025 16:57:18 +0000
Message-ID: <449568.patch.976b80484b73@nixpkgs.nixlore.dev>
In-Reply-To: <449568@nixpkgs.nixlore.dev>
References: <449568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449568/commits/976b80484b737f87122036569eaec56b353a4a5b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-bootstrap4/default.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/django-bootstrap4/default.nix b/pkgs/development/python-modules/django-bootstrap4/default.nix
index 389aaf503a41..348ae60e5095 100644
--- a/pkgs/development/python-modules/django-bootstrap4/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap4/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   uv-build,
@@ -29,6 +30,15 @@ buildPythonPackage rec {
     hash = "sha256-+G9UHW4eUGl00A/kDj+iTP7ehjj/dwUENKffvGxE6/4=";
   };
 
+  patches = [
+    # https://github.com/zostera/django-bootstrap4/pull/826
+    (fetchpatch2 {
+      name = "uv-build.patch";
+      url = "https://github.com/Prince213/django-bootstrap4/commit/e3e6b7cc6720568177d37ff0998007c84c294c5a.patch?full_index=1";
+      hash = "sha256-ZW9y8n0ZCOP37EoP32e7ue6h93KgGw1pW8Q1Q8IuNk8=";
+    })
+  ];
+
   build-system = [ uv-build ];
 
   dependencies = [ beautifulsoup4 ];
