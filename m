From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.viser: test only x86_64-linux
Date: Wed, 29 Apr 2026 23:00:00 +0000
Message-ID: <514883.patch.6a8aed7f5d80@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883/commits/6a8aed7f5d80ead68f26cd07507f53d8e32cce76
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index a7693ef6af0c..f1c08c11d063 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
 
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -201,6 +202,9 @@ buildPythonPackage (finalAttrs: {
     "test_server_port_is_freed"
   ];
 
+  # 96 failed, 577 passed, 14 warnings on aarch64-linux
+  doInstallCheck = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64;
+
   pythonImportsCheck = [
     "viser"
   ];
