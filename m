From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.starsessions: init at 2.2.1
Date: Sat, 27 Sep 2025 14:55:48 +0000
Message-ID: <446662.patch.8d85b6d71bdd@nixpkgs.nixlore.dev>
In-Reply-To: <446662@nixpkgs.nixlore.dev>
References: <446662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446662/commits/8d85b6d71bdd4f70ac339007efda9b67cf03b737
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/starsessions/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/starsessions/default.nix

diff --git a/pkgs/development/python-modules/starsessions/default.nix b/pkgs/development/python-modules/starsessions/default.nix
new file mode 100644
index 000000000000..9fbd1de35674
--- /dev/null
+++ b/pkgs/development/python-modules/starsessions/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  itsdangerous,
+  redis,
+  starlette,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  httpx,
+}:
+
+buildPythonPackage rec {
+  pname = "starsessions";
+  version = "2.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "alex-oleshkevich";
+    repo = "starsessions";
+    tag = "v${version}";
+    hash = "sha256-JI044sn6LQI37PvSLdz2dooa3v5qdHmp6DZD0p7VzJU=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    itsdangerous
+    starlette
+  ];
+
+  pythonImportsCheck = [ "starsessions" ];
+
+  optional-dependencies = {
+    redis = [
+      redis
+    ];
+  };
+
+  nativeCheckInputs = [
+    httpx
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+  ];
+
+  disabledTestPaths = [
+    "tests/backends/test_redis.py" # requires a running redis instance
+  ];
+
+  meta = {
+    description = "Advanced sessions for Starlette and FastAPI frameworks";
+    homepage = "https://github.com/alex-oleshkevich/starsessions";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57a9b0966e50..b4800eaf9397 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17622,6 +17622,8 @@ self: super: with self; {
 
   starlink-grpc-core = callPackage ../development/python-modules/starlink-grpc-core { };
 
+  starsessions = callPackage ../development/python-modules/starsessions { };
+
   stashy = callPackage ../development/python-modules/stashy { };
 
   static3 = callPackage ../development/python-modules/static3 { };
