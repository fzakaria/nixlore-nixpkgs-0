From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osmnx: fix build
Date: Thu, 29 Oct 2026 19:51:13 +0000
Message-ID: <580655.patch.8b6470543b1a@nixpkgs.nixlore.dev>
In-Reply-To: <580655@nixpkgs.nixlore.dev>
References: <580655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580655/commits/8b6470543b1a83886dc5d1941b96d6c747f7770f
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osmnx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/osmnx/default.nix b/pkgs/development/python-modules/osmnx/default.nix
index 3c172224d708..7b04bd195b8e 100644
--- a/pkgs/development/python-modules/osmnx/default.nix
+++ b/pkgs/development/python-modules/osmnx/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build==0.11.*" uv_build
+  '';
+
   dependencies = [
     geopandas
     matplotlib
