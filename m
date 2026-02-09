From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python314Packages.vbuild: replace pkgutil with importlib.util
Date: Mon, 09 Feb 2026 00:20:24 +0000
Message-ID: <488530.patch.cb8762aa46c3@nixpkgs.nixlore.dev>
In-Reply-To: <488530@nixpkgs.nixlore.dev>
References: <488530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488530/commits/cb8762aa46c3111e2951ccef9758e9086a1b9c17
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vbuild/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vbuild/default.nix b/pkgs/development/python-modules/vbuild/default.nix
index 980f0ac52d57..d2328a3d1f8f 100644
--- a/pkgs/development/python-modules/vbuild/default.nix
+++ b/pkgs/development/python-modules/vbuild/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage rec {
       --replace-fail 'version = "0.0.0"' 'version = "${version}"' \
       --replace-fail 'requires = ["poetry>=0.12"]' 'requires = ["poetry-core>=1.0.0"]' \
       --replace-fail 'build-backend = "poetry.masonry.api"' 'build-backend = "poetry.core.masonry.api"'
+    # https://github.com/manatlan/vbuild/commit/b9861bffd5d15491d5b5a4cb2a96bb71ceff0c35 is incomplete
+    substituteInPlace vbuild/__init__.py \
+      --replace-fail ", pkgutil" ", importlib.util" \
+      --replace-fail "pkgutil.find_loader" "importlib.util.find_spec"
   '';
 
   pythonRelaxDeps = [ "pscript" ];
