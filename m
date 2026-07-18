From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Package.albucore: fix build
Date: Sat, 18 Jul 2026 23:47:35 +0000
Message-ID: <543357.patch.839049de1b0f@nixpkgs.nixlore.dev>
In-Reply-To: <543357@nixpkgs.nixlore.dev>
References: <543357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543357/commits/839049de1b0f0285daeb724e3fc7923a6ae4620d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg_resources is removed in setuptools 82 ([src][1])

  [1]: https://github.com/pypa/setuptools/blob/v82.0.0/NEWS.rst

(cherry picked from commit 8a4dad5b702587042978fa159394f5c18480b4e1)
---
 pkgs/development/python-modules/albucore/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/albucore/default.nix b/pkgs/development/python-modules/albucore/default.nix
index f1b98394fb77..8000174085d1 100644
--- a/pkgs/development/python-modules/albucore/default.nix
+++ b/pkgs/development/python-modules/albucore/default.nix
@@ -22,6 +22,13 @@ buildPythonPackage rec {
     hash = "sha256-frVMPW3au/6vPRY89GIt7chCPkUMl13DpPqCPqIjz/o=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        'from pkg_resources import DistributionNotFound, get_distribution' \
+        'from importlib.metadata import PackageNotFoundError as DistributionNotFound, distribution as get_distribution'
+  '';
+
   pythonRelaxDeps = [ "opencv-python" ];
 
   build-system = [ setuptools ];
