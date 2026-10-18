From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.async-geotiff: fix build
Date: Sun, 18 Oct 2026 20:20:37 +0000
Message-ID: <575738.patch.b8bcfc8d8d3e@nixpkgs.nixlore.dev>
In-Reply-To: <575738@nixpkgs.nixlore.dev>
References: <575738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575738/commits/b8bcfc8d8d3e8dcaee1f7ce58caadc32f3eab736
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-geotiff/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/async-geotiff/default.nix b/pkgs/development/python-modules/async-geotiff/default.nix
index 131415e9b170..58a262644152 100644
--- a/pkgs/development/python-modules/async-geotiff/default.nix
+++ b/pkgs/development/python-modules/async-geotiff/default.nix
@@ -31,6 +31,10 @@ buildPythonPackage (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.8.8,<0.12.0" "uv_build>=0.8.8,<0.13.0"
+  '';
+
   build-system = [ uv-build ];
 
   dependencies = [
