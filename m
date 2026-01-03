From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.supabase-auth: init at 2.28.0
Date: Sat, 03 Jan 2026 07:00:28 +0000
Message-ID: <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
In-Reply-To: <476518@nixpkgs.nixlore.dev>
References: <476518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518/commits/6cda949dc25c6f3045583621ab276da4c1304b7b
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/supabase-auth/default.nix  | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/supabase-auth/default.nix

diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
new file mode 100644
index 000000000000..4d6f4462551a
--- /dev/null
+++ b/pkgs/development/python-modules/supabase-auth/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  httpx,
+  pydantic,
+  pyjwt,
+  pytestCheckHook,
+  faker,
+  respx,
+  pytest-mock,
+  pytest-asyncio,
+}:
+buildPythonPackage rec {
+  pname = "supabase-auth";
+  version = "2.28.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "supabase-py";
+    tag = "v${version}";
+    hash = "sha256-nK+IZRrKjNy84EC8krBvAZll5E0+jV3bLJh8qIVRElI=";
+  };
+
+  sourceRoot = "${src.name}/src/auth";
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    httpx
+    pydantic
+    pyjwt
+  ]
+  ++ httpx.optional-dependencies.http2
+  ++ pyjwt.optional-dependencies.crypto;
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    faker
+    respx
+    pytest-mock
+    pytest-asyncio
+  ];
+
+  disabledTestPaths = [
+    "tests/_sync/"
+    "tests/_async/"
+  ];
+
+  pythonImportsCheck = [ "supabase_auth" ];
+
+  meta = {
+    description = "Client library for Supabase Auth";
+    homepage = "https://github.com/supabase/supabase-py/";
+    changelog = "https://github.com/supabase/supabase-py/blob/v${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ macbucheron ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f7351e54f61..061d77c5badf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18324,6 +18324,8 @@ self: super: with self; {
 
   supabase = callPackage ../development/python-modules/supabase { };
 
+  supabase-auth = callPackage ../development/python-modules/supabase-auth { };
+
   supabase-functions = self.supafunc;
 
   supafunc = callPackage ../development/python-modules/supafunc { };
