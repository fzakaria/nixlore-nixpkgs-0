From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.django-valkey: init at 0.4.0
Date: Wed, 12 Nov 2025 19:15:46 +0000
Message-ID: <461017.patch.37cf03b3cf50@nixpkgs.nixlore.dev>
In-Reply-To: <461017@nixpkgs.nixlore.dev>
References: <461017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461017/commits/37cf03b3cf50b14be2791071524c9064aee220a6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-valkey/default.nix  | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-valkey/default.nix

diff --git a/pkgs/development/python-modules/django-valkey/default.nix b/pkgs/development/python-modules/django-valkey/default.nix
new file mode 100644
index 000000000000..f5740bb9954c
--- /dev/null
+++ b/pkgs/development/python-modules/django-valkey/default.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+
+  # propagated
+  backports-zstd,
+  brotli,
+  django,
+  libvalkey,
+  lz4,
+  msgpack,
+  msgspec,
+  valkey,
+
+  # testing
+  anyio,
+  pytest-django,
+  pytest-mock,
+  pytestCheckHook,
+  redisTestHook,
+}:
+
+buildPythonPackage rec {
+  pname = "django-valkey";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-commons";
+    repo = "django-valkey";
+    tag = version;
+    hash = "sha256-F6BycXVBmfmtRL1C05lgg/2wehcmlqA5WWGgAIxuAsE=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+    valkey
+  ];
+
+  optional-dependencies = {
+    brotli = [ brotli ];
+    libvalkey = [ libvalkey ];
+    lz4 = [ lz4 ];
+    msgpack = [ msgpack ];
+    msgspec = [ msgspec ];
+    pyzstd = [ backports-zstd ];
+    zstd = [ backports-zstd ];
+  };
+
+  pythonImportsCheck = [ "django_valkey" ];
+
+  nativeCheckInputs = [
+    anyio
+    pytest-django
+    pytest-mock
+    pytestCheckHook
+    redisTestHook # contains valkey
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  disabledTestPaths = [
+    # requires valkey cluster
+    "tests/tests_cluster/test_backend.py"
+    "tests/tests_cluster/test_cache_options.py"
+    "tests/tests_cluster/test_client.py"
+
+    # AttributeError: 'ValkeyCache' object has no attribute 'aset'
+    "tests/tests_async/test_backend.py"
+    # TypeError: object NoneType can't be used in 'await' expression
+    "tests/tests_async/test_cache_options.py"
+    # AttributeError: 'DefaultClient' object has no attribute 'aset'. Did you mean: 'hset'?
+    "tests/tests_async/test_client.py"
+    # AttributeError: 'ValkeyCache' object has no attribute 'ahas_key'
+    "tests/tests_async/test_session.py"
+
+    "tests/tests_async/test_requests.py"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "Valkey backend for django";
+    homepage = "https://github.com/django-commons/django-valkey";
+    changelog = "https://github.com/django-commons/django-valkey/releases/tag/${version}";
+    license = licenses.bsd3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd19136a6ac9..b36d894bf274 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4388,6 +4388,8 @@ self: super: with self; {
 
   django-types = callPackage ../development/python-modules/django-types { };
 
+  django-valkey = callPackage ../development/python-modules/django-valkey { };
+
   django-versatileimagefield =
     callPackage ../development/python-modules/django-versatileimagefield
       { };
