From: "Joao Palharini" <joao@palharini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.okta_2: init at 2.9.13
Date: Fri, 10 Jul 2026 19:37:00 +0000
Message-ID: <540481.patch.5d8063dacba5@nixpkgs.nixlore.dev>
In-Reply-To: <540481@nixpkgs.nixlore.dev>
References: <540481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540481/commits/5d8063dacba50e6c7484ad8841c2c3e4611317aa
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/okta/2.nix | 90 ++++++++++++++++++++++
 pkgs/top-level/python-packages.nix         |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/okta/2.nix

diff --git a/pkgs/development/python-modules/okta/2.nix b/pkgs/development/python-modules/okta/2.nix
new file mode 100644
index 000000000000..b6e4d2a44ce6
--- /dev/null
+++ b/pkgs/development/python-modules/okta/2.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  aenum,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  flatdict,
+  jwcrypto,
+  pycryptodomex,
+  pydash,
+  pyfakefs,
+  pyjwt,
+  pytest-asyncio,
+  pytest-mock,
+  pytest-recording,
+  pytestCheckHook,
+  pyyaml,
+  setuptools,
+  xmltodict,
+  yarl,
+}:
+
+# gimme-aws-creds 2.8.2 requires okta < 3, but upstream nixpkgs `okta` has
+# already moved to the pydantic-based 3.x rewrite. This pins the last okta 2.x
+# release so gimme-aws-creds keeps building. Remove once gimme-aws-creds
+# releases a version compatible with okta 3.
+buildPythonPackage rec {
+  pname = "okta";
+  version = "2.9.13";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jY6SZ1G3+NquF5TfLsGw6T9WO4smeBYT0gXLnRDoN+8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aenum
+    aiohttp
+    flatdict
+    jwcrypto
+    pycryptodomex
+    pydash
+    pyjwt
+    pyyaml
+    xmltodict
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    pyfakefs
+    pytest-asyncio
+    pytest-mock
+    pytest-recording
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "tests/unit" ];
+
+  disabledTests = [
+    # network access / live-recording related, not replayable from bundled cassettes
+    "test_client_raise_exception"
+    "test_client_invalid_url"
+  ];
+
+  pythonImportsCheck = [
+    "okta"
+    "okta.cache"
+    "okta.client"
+    "okta.config"
+    "okta.errors"
+    "okta.exceptions"
+    "okta.http_client"
+    "okta.models"
+  ];
+
+  # okta must stay at 2.x for gimme-aws-creds, see
+  # https://github.com/NixOS/nixpkgs/pull/494062
+  passthru.skipBulkUpdate = true;
+
+  meta = {
+    description = "Python SDK for the Okta Management API";
+    homepage = "https://github.com/okta/okta-sdk-python";
+    changelog = "https://github.com/okta/okta-sdk-python/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jbgosselin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c3d60eb6d71..0c362e5db4d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12031,6 +12031,8 @@ self: super: with self; {
 
   okta = callPackage ../development/python-modules/okta { };
 
+  okta_2 = callPackage ../development/python-modules/okta/2.nix { };
+
   oldest-supported-numpy = callPackage ../development/python-modules/oldest-supported-numpy { };
 
   oldmemo = callPackage ../development/python-modules/oldmemo { };
