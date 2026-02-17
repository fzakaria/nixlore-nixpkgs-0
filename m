From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] python3Packages.launchdarkly-server-sdk: init at 9.15.0
Date: Tue, 17 Feb 2026 11:57:13 +0000
Message-ID: <491371.patch.a4dda3e90826@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/a4dda3e9082620bf1d10101794927172f5838d58
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../launchdarkly-server-sdk/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/launchdarkly-server-sdk/default.nix

diff --git a/pkgs/development/python-modules/launchdarkly-server-sdk/default.nix b/pkgs/development/python-modules/launchdarkly-server-sdk/default.nix
new file mode 100644
index 000000000000..063f34699966
--- /dev/null
+++ b/pkgs/development/python-modules/launchdarkly-server-sdk/default.nix
@@ -0,0 +1,62 @@
+{
+  buildPythonPackage,
+  certifi,
+  expiringdict,
+  fetchFromGitHub,
+  jsonpickle,
+  launchdarkly-eventsource,
+  lib,
+  mock,
+  nix-update-script,
+  poetry-core,
+  pyrfc3339,
+  pytestCheckHook,
+  pyyaml,
+  redis,
+  redisTestHook,
+  semver,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "launchdarkly-server-sdk";
+  version = "9.15.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "launchdarkly";
+    repo = "python-server-sdk";
+    tag = version;
+    hash = "sha256-iE27AWOMasycn2oiuXXwKxJyIvhAcQafN+v5N/AN/7s=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    launchdarkly-eventsource
+    certifi
+    expiringdict
+    pyrfc3339
+    semver
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    jsonpickle
+    mock
+    pytestCheckHook
+    pyyaml
+    redis
+    redisTestHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "LaunchDarkly Server-side SDK for Python";
+    homepage = "https://github.com/launchdarkly/python-server-sdk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mrtipson ];
+    changelog = "https://github.com/launchdarkly/python-server-sdk/releases/tag/${src.tag}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98ce6991499a..dfa26f8b388b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8410,6 +8410,8 @@ self: super: with self; {
 
   launchdarkly-eventsource = callPackage ../development/python-modules/launchdarkly-eventsource { };
 
+  launchdarkly-server-sdk = callPackage ../development/python-modules/launchdarkly-server-sdk { };
+
   launchpadlib = callPackage ../development/python-modules/launchpadlib { };
 
   laundrify-aio = callPackage ../development/python-modules/laundrify-aio { };
