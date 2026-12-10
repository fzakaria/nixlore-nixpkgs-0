From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headroom: 0.44.0 -> 0.46.0
Date: Thu, 10 Dec 2026 11:36:10 +0000
Message-ID: <600301.patch.3f9d77a92c26@nixpkgs.nixlore.dev>
In-Reply-To: <600301@nixpkgs.nixlore.dev>
References: <600301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600301/commits/3f9d77a92c26963b818525262ab421c00ec07d97
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/headroomlabs-ai/headroom/compare/v0.44.0...v0.46.0
---
 pkgs/by-name/he/headroom/package.nix                      | 6 +++---
 .../he/headroom/preserve-sandbox-proxy-environment.patch  | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index f823b75254b8..38f1b16a8c28 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -108,7 +108,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "headroom";
-  version = "0.44.0";
+  version = "0.46.0";
   pyproject = true;
 
   # Many tests bind local sockets
@@ -118,7 +118,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "headroomlabs-ai";
     repo = "headroom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t3hBnXKRzzMOFPFTyFu6+uV0QVGKJH4ZjIXQVG/4I5U=";
+    hash = "sha256-qECM4aUQc9BS2hzwt5oXf9nyNccXfd9y3UmNSD64Z2g=";
   };
 
   patches = [
@@ -130,7 +130,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-hhfYzkv7N/7L1Gv9I9RcnLRsrTjcRkBroo5ei5VbuHU=";
+    hash = "sha256-F0eNPLA6d87nNi8iU73Yt+AU5r6xlcBMeyB0yJtiZVQ=";
   };
 
   build-system = [
diff --git a/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch b/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
index a02cf23db5a9..ea0d679ad07e 100644
--- a/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
+++ b/pkgs/by-name/he/headroom/preserve-sandbox-proxy-environment.patch
@@ -1,13 +1,13 @@
 diff --git a/tests/conftest.py b/tests/conftest.py
-index 6cbec0ec..48a08e7c 100644
+index dcfa730c..288449fb 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -95,9 +95,20 @@ def _skip_proxy_port_preflight_unless_exercised(
+@@ -149,9 +149,20 @@ def _ccr_store_path(tmp_path_factory):
  
  
  @pytest.fixture(autouse=True)
--def _scrub_developer_headroom_env(monkeypatch, tmp_path, tmp_path_factory):
-+def _scrub_developer_headroom_env(request, monkeypatch, tmp_path, tmp_path_factory):
+-def _scrub_developer_headroom_env(monkeypatch, tmp_path, tmp_path_factory, _ccr_store_path):
++def _scrub_developer_headroom_env(request, monkeypatch, tmp_path, tmp_path_factory, _ccr_store_path):
 +    sandbox_proxy_tests = (
 +        "tests/test_hermes_passthrough_compression.py",
 +        "tests/test_proxy/test_anthropic_upstream_header.py",
