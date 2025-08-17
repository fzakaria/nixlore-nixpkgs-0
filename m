From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] python3Packages.cadwyn: init at 5.6.1
Date: Sun, 17 Aug 2025 11:42:06 +0000
Message-ID: <434461.patch.ba61bcfe8c72@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461/commits/ba61bcfe8c72c6f853c2f7c22e52bad17f66ec44
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions currently don't build with fastapi 0.121

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/cadwyn/default.nix         | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/cadwyn/default.nix

diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
new file mode 100644
index 000000000000..0049172411ce
--- /dev/null
+++ b/pkgs/development/python-modules/cadwyn/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  # runtime dependencies
+  fastapi,
+  issubclass,
+  jinja2,
+  pydantic,
+  starlette,
+  typing-extensions,
+  typing-inspection,
+  # test dependencies
+  dirty-equals,
+  httpx,
+  inline-snapshot,
+  pydantic-settings,
+  pytest-fixture-classes,
+  python-multipart,
+  svcs,
+  typer,
+  uvicorn,
+}:
+
+buildPythonPackage rec {
+  pname = "cadwyn";
+  version = "5.6.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "zmievsa";
+    repo = "cadwyn";
+    tag = version;
+    hash = "sha256-VVi79c/Y1mu520H/7gy9lGdBIVuKsYedU49P501NQao=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    fastapi
+    issubclass
+    jinja2
+    pydantic
+    starlette
+    typing-extensions
+    typing-inspection
+  ];
+
+  pythonImportsCheck = [ "cadwyn" ];
+
+  nativeCheckInputs = [
+    dirty-equals
+    httpx
+    inline-snapshot
+    pydantic-settings
+    pytest-fixture-classes
+    pytestCheckHook
+    python-multipart
+    svcs
+    typer
+    uvicorn
+  ];
+
+  meta = {
+    description = "Production-ready community-driven modern Stripe-like API versioning in FastAPI";
+    homepage = "https://github.com/zmievsa/cadwyn";
+    changelog = "https://github.com/zmievsa/cadwyn/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 596879868cb3..5846bd415e0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2383,6 +2383,8 @@ self: super: with self; {
 
   cachy = callPackage ../development/python-modules/cachy { };
 
+  cadwyn = callPackage ../development/python-modules/cadwyn { };
+
   caffe = toPythonModule (
     pkgs.caffe.override {
       pythonSupport = true;
