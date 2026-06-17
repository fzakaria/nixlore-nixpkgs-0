From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.kgb: don't add a .dev0 suffix to version
Date: Wed, 17 Jun 2026 20:51:58 +0000
Message-ID: <532778.patch.f4b20637d7a4@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/f4b20637d7a4586dae431a2014ce88c9cd770db3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kgb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/kgb/default.nix b/pkgs/development/python-modules/kgb/default.nix
index 4b1a565fe73b..569e6e8583f4 100644
--- a/pkgs/development/python-modules/kgb/default.nix
+++ b/pkgs/development/python-modules/kgb/default.nix
@@ -18,6 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-hNJXoUIyrCB9PCWLCmN81F6pBRwZApDR6JWA0adyklw=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail "tag_build = .dev" ""
+  '';
+
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "kgb" ];
