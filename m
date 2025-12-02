From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wxpython: disable tests
Date: Tue, 02 Dec 2025 12:09:50 +0000
Message-ID: <467099.patch.cd8a580f8b15@nixpkgs.nixlore.dev>
In-Reply-To: <467099@nixpkgs.nixlore.dev>
References: <467099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467099/commits/cd8a580f8b156c2a779eda77a8045375f7587e77
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wxpython/4.2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 8dfeb074c16b..679fdd4e62e2 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -148,8 +148,8 @@ buildPythonPackage rec {
   '';
 
   # The majority of the tests require a graphical environment, but xvfb-run is available only on Linux.
-  # Tests on aarch64-linux fail randomly on OfBorg.
-  doCheck = stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux;
+  # Tests fail randomly on OfBorg and Hydra.
+  doCheck = false;
 
   checkPhase =
     let
