From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttnn: explicitly disable tests
Date: Mon, 12 Oct 2026 17:20:21 +0000
Message-ID: <573286.patch.76c14a67c2d6@nixpkgs.nixlore.dev>
In-Reply-To: <573286@nixpkgs.nixlore.dev>
References: <573286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573286/commits/76c14a67c2d6432a6047200f18ee30b9d33be57f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttnn/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
index bd5e17d35292..e77ee5ac4493 100644
--- a/pkgs/development/python-modules/ttnn/default.nix
+++ b/pkgs/development/python-modules/ttnn/default.nix
@@ -77,6 +77,10 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "ttnn" ];
 
+  # Tests need access to a physical chip:
+  #   TT_FATAL: No chips detected in the cluster (assert.hpp:104)
+  doCheck = false;
+
   meta = {
     description = "Python library and operator framework for Tenstorrent devices (TT-NN)";
     homepage = "https://github.com/tenstorrent/tt-metal";
