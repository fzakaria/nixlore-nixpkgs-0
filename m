From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.supabase-functions: init at 2.28.0
Date: Sat, 03 Jan 2026 08:33:02 +0000
Message-ID: <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
In-Reply-To: <476532@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532/commits/6f9df4031e0d8bba75cc99ecdc3972237ce6a7e0
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../supabase-functions/default.nix            | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/supabase-functions/default.nix

diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
new file mode 100644
index 000000000000..3b213eb7e187
--- /dev/null
+++ b/pkgs/development/python-modules/supabase-functions/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
+  lib,
+  pyjwt,
+  pytest-asyncio,
+  pytestCheckHook,
+  strenum,
+  uv-build,
+  yarl,
+}:
+
+buildPythonPackage rec {
+  pname = "supabase-functions";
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
+  sourceRoot = "${src.name}/src/functions";
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    strenum
+    yarl
+    httpx
+  ]
+  ++ httpx.optional-dependencies.http2;
+
+  # Upstream pins `uv_build>=0.8.3,<0.9.0`, but nixpkgs ships `uv-build` 0.9.x.
+  # Relax the upper bound to accept the 0.9 series, consistent with uv’s documentation examples:
+  # https://docs.astral.sh/uv/concepts/build-backend/#using-the-uv-build-backend
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyjwt
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "supabase_functions" ];
+
+  meta = {
+    description = "Client library for Supabase Functions";
+    homepage = "https://github.com/supabase/supabase-py";
+    changelog = "https://github.com/supabase/supabase-py/blob/v${src.tag}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ macbucheron ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcb0a5310058..ed1abe06ab86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18330,7 +18330,7 @@ self: super: with self; {
 
   supabase = callPackage ../development/python-modules/supabase { };
 
-  supabase-functions = self.supafunc;
+  supabase-functions = callPackage ../development/python-modules/supabase-functions { };
 
   supafunc = callPackage ../development/python-modules/supafunc { };
 
