From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiointercept: init at 0.1.7
Date: Fri, 19 Jun 2026 03:57:11 +0000
Message-ID: <533177.patch.647a7396861b@nixpkgs.nixlore.dev>
In-Reply-To: <533177@nixpkgs.nixlore.dev>
References: <533177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533177/commits/647a7396861b5c61d4921b2916a2835c20527971
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiointercept/default.nix   | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiointercept/default.nix

diff --git a/pkgs/development/python-modules/aiointercept/default.nix b/pkgs/development/python-modules/aiointercept/default.nix
new file mode 100644
index 000000000000..6bb008ebb528
--- /dev/null
+++ b/pkgs/development/python-modules/aiointercept/default.nix
@@ -0,0 +1,73 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  ddt,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  multidict,
+  pytest-asyncio,
+  pytestCheckHook,
+  yarl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiointercept";
+  version = "0.1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Polandia94";
+    repo = "aiointercept";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+tl3Cb2Lkl40FdPNs5byCNoyfm9g6wEKtR0nT1jjrx0=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    multidict
+    yarl
+  ];
+
+  pythonImportsCheck = [
+    "aiointercept"
+    "aiointercept.pytest_plugin"
+  ];
+
+  nativeCheckInputs = [
+    ddt
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # different indentation
+    "test_assert_called_with_json"
+    "test_assert_called_with_data_bytes"
+    "test_assert_called_with_data_dict"
+    "test_assert_called_with_strict_headers_fail"
+    # connect to DNS servers
+    "test_address_as_instance_of_url_combined_with_pass_through"
+    "test_pass_through_unmatched_requests"
+    "test_pass_through_with_origin_params"
+    "test_passthrough_host_is_allowed"
+    "test_passthrough_https_explicit"
+    "test_passthrough_unmatched_allows_real_requests"
+    "test_passthrough_unmatched_https_no_patterns"
+    "test_passthrough_unmatched_https_with_patterns"
+    "test_passthrough_unmatched_url_handler_unknown_path_proxied"
+    "test_passthrough_unmatched_with_pattern_proxies_unmatched"
+    "test_real_request_then_mock_same_host_ignores_stale_dns"
+    "test_shared_resolve_no_active_instances_uses_real_resolver"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Polandia94/aiointercept/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Aiohttp mock library that routes requests through a real test server";
+    homepage = "https://github.com/Polandia94/aiointercept";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d541bce8d91e..d990054b7e56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -374,6 +374,8 @@ self: super: with self; {
 
   aioimmich = callPackage ../development/python-modules/aioimmich { };
 
+  aiointercept = callPackage ../development/python-modules/aiointercept { };
+
   aioitertools = callPackage ../development/python-modules/aioitertools { };
 
   aiojellyfin = callPackage ../development/python-modules/aiojellyfin { };
