From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.django-vpg: init at 0.4.0
Date: Fri, 14 Aug 2026 00:48:54 +0000
Message-ID: <552485.patch.4310d6ac325e@nixpkgs.nixlore.dev>
In-Reply-To: <552485@nixpkgs.nixlore.dev>
References: <552485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552485/commits/4310d6ac325e07296f5810c82a88b1a49c23bc6b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-vpg/default.nix     | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-vpg/default.nix

diff --git a/pkgs/development/python-modules/django-vpg/default.nix b/pkgs/development/python-modules/django-vpg/default.nix
new file mode 100644
index 000000000000..3eb9db7f7047
--- /dev/null
+++ b/pkgs/development/python-modules/django-vpg/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  django,
+  django-async-backend,
+  fetchFromGitLab,
+  postgresql,
+  postgresqlTestHook,
+  psycopg,
+  pytest-asyncio,
+  pytest-postgresql,
+  pytestCheckHook,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-vpg";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "glitchtip";
+    repo = "django-vpg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OTmiTuEITDXvjfwfMsDsFGB+/RitpixPZkaQsgTccw8=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-OogYNLzPk7Dxkzkevkjsgrl8fRb1TE9wEqhVIRkhknU=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = [
+    django
+    psycopg
+  ];
+
+  optional-dependencies = {
+    async = [ django-async-backend ];
+  };
+
+  pythonImportsCheck = [ "django_vpg" ];
+
+  env = {
+    VPG_TEST_DSN = "postgres://postgres@127.0.0.1:5432/postgres";
+  };
+
+  preCheck = ''
+    rm -r django_vpg
+  '';
+
+  postgresqlEnableTCP = 1;
+
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+    pytest-asyncio
+    pytest-postgresql
+    pytestCheckHook
+  ]
+  ++ lib.optionals (
+    lib.versions.major django.version == "6"
+  ) finalAttrs.passthru.optional-dependencies.async;
+
+  meta = {
+    description = "Rust-powered PostgreSQL driver and Django database backend";
+    homepage = "https://gitlab.com/glitchtip/django-vpg/";
+    changelog = "https://gitlab.com/glitchtip/django-vpg/-/releases/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      defelo
+      felbinger
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee48a5f90e87..b589d36ecb85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4895,6 +4895,8 @@ self: super: with self; {
 
   django-vite = callPackage ../development/python-modules/django-vite { };
 
+  django-vpg = callPackage ../development/python-modules/django-vpg { };
+
   django-vtasks = callPackage ../development/python-modules/django-vtasks { };
 
   django-waffle = callPackage ../development/python-modules/django-waffle { };
