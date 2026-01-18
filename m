From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/43] python3Packages.skorch: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:18 +0000
Message-ID: <481332.patch.6b65f6c2c66d@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/6b65f6c2c66da3bc7ed818c549b962648963135e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skorch/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
index 1b88c9a8ed46..bae7550aefa2 100644
--- a/pkgs/development/python-modules/skorch/default.nix
+++ b/pkgs/development/python-modules/skorch/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   numpy,
   scikit-learn,
   scipy,
@@ -35,7 +34,7 @@ buildPythonPackage rec {
 
   # AttributeError: 'NoneType' object has no attribute 'span' with Python 3.13
   # https://github.com/skorch-dev/skorch/issues/1080
-  disabled = pythonOlder "3.9" || pythonAtLeast "3.13";
+  disabled = pythonAtLeast "3.13";
 
   build-system = [ setuptools ];
 
