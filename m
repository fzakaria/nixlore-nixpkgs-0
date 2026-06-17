From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.minimock: fix version in minimock.py
Date: Wed, 17 Jun 2026 20:52:10 +0000
Message-ID: <532778.patch.f0c9c59635b0@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/f0c9c59635b042337af205cfe1ac0911768fe4e3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minimock/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/minimock/default.nix b/pkgs/development/python-modules/minimock/default.nix
index fa45081db6a1..45800dd802ef 100644
--- a/pkgs/development/python-modules/minimock/default.nix
+++ b/pkgs/development/python-modules/minimock/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage rec {
     hash = "sha256-Ut3iKc7Sr28uGgWCV3K3CS+gBta2icvbUPMjjo4fflU=";
   };
 
+  postPatch = ''
+    substituteInPlace minimock.py \
+      --replace-fail "__version__ = '1.2.10.dev0'" "__version__ = '${version}'"
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   # Module has no tests
