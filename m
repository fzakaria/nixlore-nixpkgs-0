From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.glyphsets: fix build
Date: Mon, 05 Oct 2026 01:52:59 +0000
Message-ID: <570347.patch.5247220d9554@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/5247220d95548f0ef3f06d9f38968dd5652cae44
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glyphsets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glyphsets/default.nix b/pkgs/development/python-modules/glyphsets/default.nix
index 27fbeff1b852..448a3481c048 100644
--- a/pkgs/development/python-modules/glyphsets/default.nix
+++ b/pkgs/development/python-modules/glyphsets/default.nix
@@ -27,8 +27,8 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "setuptools_scm>=8.1.0,<8.2" setuptools_scm
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools_scm[toml]>=8.1.0,<8.2" "setuptools_scm"
   '';
 
   env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
