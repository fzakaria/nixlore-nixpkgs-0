From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.psnawp: init at 3.0.0
Date: Thu, 17 Jul 2025 01:47:53 +0000
Message-ID: <425970.patch.9b8a2965a71e@nixpkgs.nixlore.dev>
In-Reply-To: <425970@nixpkgs.nixlore.dev>
References: <425970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425970/commits/9b8a2965a71ed932c0adcf1e6a6f8b51d085ea9d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/psnawp/default.nix         | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/psnawp/default.nix

diff --git a/pkgs/development/python-modules/psnawp/default.nix b/pkgs/development/python-modules/psnawp/default.nix
new file mode 100644
index 000000000000..a152dc689f47
--- /dev/null
+++ b/pkgs/development/python-modules/psnawp/default.nix
@@ -0,0 +1,46 @@
+{
+  buildPythonPackage,
+  fetchFromGitea,
+  lib,
+  poetry-core,
+  pycountry,
+  pyrate-limiter,
+  requests,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "psnawp";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "YoshikageKira";
+    repo = "psnawp";
+    tag = "v${version}";
+    hash = "sha256-JS8VGwIsCr21rwjXCRUXsoVHfFyLTZtgp+ZJcXWCCsQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pycountry
+    pyrate-limiter
+    requests
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "psnawp_api" ];
+
+  # tests access the actual PlayStation Network API
+  doCheck = false;
+
+  meta = {
+    changelog = "https://codeberg.org/YoshikageKira/psnawp/releases/tag/${src.tag}";
+    description = "Python API Wrapper for PlayStation Network API";
+    homepage = "https://codeberg.org/YoshikageKira/psnawp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bd972a556b9..1aad5d64fa96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12005,6 +12005,8 @@ self: super: with self; {
 
   psd-tools = callPackage ../development/python-modules/psd-tools { };
 
+  psnawp = callPackage ../development/python-modules/psnawp { };
+
   psrpcore = callPackage ../development/python-modules/psrpcore { };
 
   psutil = callPackage ../development/python-modules/psutil { };
