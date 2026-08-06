From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.loop-rate-limiters: init at 1.2.0
Date: Thu, 06 Aug 2026 13:23:42 +0000
Message-ID: <549876.patch.9ca546b1f361@nixpkgs.nixlore.dev>
In-Reply-To: <549876@nixpkgs.nixlore.dev>
References: <549876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549876/commits/9ca546b1f3611a2a2264adc81dc88ed3cfc81fb7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../loop-rate-limiters/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/loop-rate-limiters/default.nix

diff --git a/pkgs/development/python-modules/loop-rate-limiters/default.nix b/pkgs/development/python-modules/loop-rate-limiters/default.nix
new file mode 100644
index 000000000000..4f868686073e
--- /dev/null
+++ b/pkgs/development/python-modules/loop-rate-limiters/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  pytest-asyncio,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "loop-rate-limiters";
+  version = "1.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "stephane-caron";
+    repo = "loop-rate-limiters";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r/Kj8rU3mDWwNKZnbM4NWbCFTi5C6wH7qkfjcjT4bZA=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # RuntimeError: There is no current event loop in thread 'MainThread'.
+    "test_period_dt"
+  ];
+
+  pythonImportsCheck = [
+    "loop_rate_limiters"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Loop rate limiters in Python with an API similar to rospy.Rate";
+    homepage = "https://github.com/stephane-caron/loop-rate-limiters";
+    changelog = "https://github.com/stephane-caron/loop-rate-limiters/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c55f3f9197a..052b73ae7e5b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9972,6 +9972,8 @@ self: super: with self; {
 
   loompy = callPackage ../development/python-modules/loompy { };
 
+  loop-rate-limiters = callPackage ../development/python-modules/loop-rate-limiters { };
+
   looptime = callPackage ../development/python-modules/looptime { };
 
   loopy = callPackage ../development/python-modules/loopy { };
