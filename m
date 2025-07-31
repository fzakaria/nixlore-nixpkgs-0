From: "Siege" <15473103+Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] supabase: init at 2.16.0
Date: Thu, 31 Jul 2025 14:49:08 +0000
Message-ID: <429864.patch.ccff2d3fb038@nixpkgs.nixlore.dev>
In-Reply-To: <429864@nixpkgs.nixlore.dev>
References: <429864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429864/commits/ccff2d3fb0389b96ff3c88ccace78727f222c7e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bb0ea9c9eb9da4df23efd6f416075df30f8b236)
---
 .../python-modules/supabase/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/supabase/default.nix

diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
new file mode 100644
index 000000000000..ddfb3e461ca9
--- /dev/null
+++ b/pkgs/development/python-modules/supabase/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  gotrue,
+  postgrest-py,
+  realtime,
+  storage3,
+  supafunc,
+  httpx,
+  pytestCheckHook,
+  python-dotenv,
+  pytest-asyncio,
+  pydantic,
+}:
+
+buildPythonPackage rec {
+  pname = "supabase-py";
+  version = "2.16.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "supabase-py";
+    rev = "v${version}";
+    hash = "sha256-n+LVC4R9m/BKID9wLEMw/y/2I589TUXTygSIPfTZwB8=";
+  };
+
+  build-system = [ poetry-core ];
+
+  propagatedBuildInputs = [
+    postgrest-py
+    realtime
+    gotrue
+    httpx
+    storage3
+    supafunc
+    pydantic
+  ];
+
+  nativeBuildInputs = [
+    pytestCheckHook
+    python-dotenv
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "supabase" ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://github.com/supabase/supabase-py";
+    license = lib.licenses.mit;
+    description = "Supabas client for Python";
+    maintainers = with lib.maintainers; [ siegema ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 12e8cdab1615..951435ebdc04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16904,6 +16904,8 @@ self: super: with self; {
 
   sunweg = callPackage ../development/python-modules/sunweg { };
 
+  supabase = callPackage ../development/python-modules/supabase { };
+
   supabase-functions = self.supafunc;
 
   supafunc = callPackage ../development/python-modules/supafunc { };
