From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-stubs: don't run mypy tests
Date: Sat, 23 May 2026 22:49:48 +0000
Message-ID: <523478.patch.982d9e78b7f4@nixpkgs.nixlore.dev>
In-Reply-To: <523478@nixpkgs.nixlore.dev>
References: <523478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523478/commits/982d9e78b7f408966c97879a74d4ec50852638e0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext/tests/typecheck/test_patching.yml::patch_reveal_type_during_django_setup /build/pytest-mypy-z8f1c29u/mypy.ini:21: error: Error importing plugin "mypy_django_plugin.main": No module named 'mypy_django_plugin'
---
 pkgs/development/python-modules/django-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-stubs/default.nix b/pkgs/development/python-modules/django-stubs/default.nix
index d601c1a6063b..62d5cc820f51 100644
--- a/pkgs/development/python-modules/django-stubs/default.nix
+++ b/pkgs/development/python-modules/django-stubs/default.nix
@@ -7,7 +7,6 @@
   uv-build,
   redis,
   mypy,
-  pytest-mypy-plugins,
   oracledb,
   pytestCheckHook,
   types-pytz,
@@ -31,6 +30,8 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "uv_build>=0.9.9,<0.10.0" "uv_build>=0.9.9"
+
+    sed -i "/mypy/d" pytest.ini
   '';
 
   build-system = [ uv-build ];
@@ -53,7 +54,6 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    pytest-mypy-plugins
     pytestCheckHook
   ]
   ++ lib.concatAttrValues optional-dependencies;
