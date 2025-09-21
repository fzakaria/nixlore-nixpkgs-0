From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycdio: set updateScript
Date: Sun, 21 Sep 2025 00:38:06 +0000
Message-ID: <444814.patch.5f9ef8cc4470@nixpkgs.nixlore.dev>
In-Reply-To: <444814@nixpkgs.nixlore.dev>
References: <444814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444814/commits/5f9ef8cc447073f7d43fd365e9c82e6365759247
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycdio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
index 2299cd3b9090..fe191d948abd 100644
--- a/pkgs/development/python-modules/pycdio/default.nix
+++ b/pkgs/development/python-modules/pycdio/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
   setuptools,
   pkg-config,
   swig,
@@ -42,6 +43,10 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "test/test-*.py" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://www.gnu.org/software/libcdio/";
     changelog = "https://github.com/rocky/pycdio/blob/${src.rev}/ChangeLog";
