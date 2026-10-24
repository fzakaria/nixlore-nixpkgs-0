From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aetcd: fix postPatch
Date: Sat, 24 Oct 2026 09:19:53 +0000
Message-ID: <578222.patch.a0d2dd70a5f6@nixpkgs.nixlore.dev>
In-Reply-To: <578222@nixpkgs.nixlore.dev>
References: <578222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578222/commits/a0d2dd70a5f6834547a1c6930a54ba3183e0d3f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aetcd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aetcd/default.nix b/pkgs/development/python-modules/aetcd/default.nix
index 33480a7b428c..e54161cbd2d9 100644
--- a/pkgs/development/python-modules/aetcd/default.nix
+++ b/pkgs/development/python-modules/aetcd/default.nix
@@ -25,8 +25,9 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "setuptools_scm==6.3.2" "setuptools_scm"
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==82.0.1" "setuptools" \
+      --replace-fail "setuptools-scm[toml]==10.0.5" "setuptools_scm"
   '';
 
   pythonRelaxDeps = [ "protobuf" ];
