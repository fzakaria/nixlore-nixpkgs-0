From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python3Packages.launchdarkly-eventsource: init at 1.5.1
Date: Tue, 17 Feb 2026 11:57:11 +0000
Message-ID: <491371.patch.03bd2368a706@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/03bd2368a706774021fb41fe5b8fc21dd7fe700e
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../launchdarkly-eventsource/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/launchdarkly-eventsource/default.nix

diff --git a/pkgs/development/python-modules/launchdarkly-eventsource/default.nix b/pkgs/development/python-modules/launchdarkly-eventsource/default.nix
new file mode 100644
index 000000000000..1204d8a11295
--- /dev/null
+++ b/pkgs/development/python-modules/launchdarkly-eventsource/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  poetry-core,
+  pytestCheckHook,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "launchdarkly_eventsource";
+  version = "1.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "launchdarkly";
+    repo = "python-eventsource";
+    tag = version;
+    hash = "sha256-NA/opx+eLRDyIgjPtuG6JPoqM6gBDjF6BjkNG1th+u4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Server-Sent Events client for Python ";
+    homepage = "https://github.com/launchdarkly/python-eventsource";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mrtipson ];
+    changelog = "https://github.com/launchdarkly/python-eventsource/releases/tag/${src.tag}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 248861fdf8b5..98ce6991499a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8408,6 +8408,8 @@ self: super: with self; {
 
   latexrestricted = callPackage ../development/python-modules/latexrestricted { };
 
+  launchdarkly-eventsource = callPackage ../development/python-modules/launchdarkly-eventsource { };
+
   launchpadlib = callPackage ../development/python-modules/launchpadlib { };
 
   laundrify-aio = callPackage ../development/python-modules/laundrify-aio { };
