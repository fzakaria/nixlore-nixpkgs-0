From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.london-tube-status: fix version in setup.py
Date: Wed, 17 Jun 2026 20:52:46 +0000
Message-ID: <532778.patch.7991a7309964@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/7991a730996469fe3960d705dc111ce3c4bd71b6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/london-tube-status/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/london-tube-status/default.nix b/pkgs/development/python-modules/london-tube-status/default.nix
index 9f47872987fd..656ff7b39003 100644
--- a/pkgs/development/python-modules/london-tube-status/default.nix
+++ b/pkgs/development/python-modules/london-tube-status/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-0uDCrF3abx94X47LQxgALirSF/spJPVD91G2WqXaDVs=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'VERSION = "0.6.1"' 'VERSION = "${version}"'
+  '';
+
   build-system = [
     setuptools
   ];
