From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.uvicorn-worker: init at 0.3.0
Date: Fri, 08 Aug 2025 18:49:33 +0000
Message-ID: <432068.patch.e0fd0de587aa@nixpkgs.nixlore.dev>
In-Reply-To: <432068@nixpkgs.nixlore.dev>
References: <432068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432068/commits/e0fd0de587aa7a19d007694d0f2f753f05ac5c81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uvicorn worker for Gunicorn

https://github.com/Kludex/uvicorn-worker
---
 .../python-modules/uvicorn-worker/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/uvicorn-worker/default.nix

diff --git a/pkgs/development/python-modules/uvicorn-worker/default.nix b/pkgs/development/python-modules/uvicorn-worker/default.nix
new file mode 100644
index 000000000000..320dee57a853
--- /dev/null
+++ b/pkgs/development/python-modules/uvicorn-worker/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gunicorn,
+  hatchling,
+  httpx,
+  pytestCheckHook,
+  trustme,
+  uvicorn,
+}:
+
+buildPythonPackage rec {
+  pname = "uvicorn-worker";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kludex";
+    repo = "uvicorn-worker";
+    tag = version;
+    hash = "sha256-a5L4H1Bym5Dx9/pGL/Vz6ZO699t/1Wmc1ExIb0t/ISc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    gunicorn
+    uvicorn
+  ];
+
+  nativeCheckInputs = [
+    gunicorn
+    httpx
+    pytestCheckHook
+    trustme
+  ];
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+  '';
+
+  pythonImportsCheck = [ "uvicorn_worker" ];
+
+  meta = {
+    description = "Uvicorn worker for Gunicorn";
+    homepage = "https://github.com/Kludex/uvicorn-worker";
+    changelog = "https://github.com/Kludex/uvicorn-worker/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 157c0c161964..6d259618a0ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19260,6 +19260,8 @@ self: super: with self; {
 
   uvicorn = callPackage ../development/python-modules/uvicorn { };
 
+  uvicorn-worker = callPackage ../development/python-modules/uvicorn-worker { };
+
   uvloop = callPackage ../development/python-modules/uvloop { };
 
   uwsgi-chunked = callPackage ../development/python-modules/uwsgi-chunked { };
