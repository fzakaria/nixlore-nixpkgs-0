From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.retryrequests: init at 0.2.0
Date: Fri, 17 Jul 2026 10:48:33 +0000
Message-ID: <542909.patch.fafde094c109@nixpkgs.nixlore.dev>
In-Reply-To: <542909@nixpkgs.nixlore.dev>
References: <542909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542909/commits/fafde094c10914b2ea1b5a693949cffda9f92e53
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode <opencode/deepseek-v4-flash-free>
---
 .../python-modules/retryrequests/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/retryrequests/default.nix

diff --git a/pkgs/development/python-modules/retryrequests/default.nix b/pkgs/development/python-modules/retryrequests/default.nix
new file mode 100644
index 000000000000..b7845225f9ac
--- /dev/null
+++ b/pkgs/development/python-modules/retryrequests/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "retryrequests";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thombashi";
+    repo = "retryrequests";
+    tag = "v${version}";
+    hash = "sha256-bla17VebkQlga6K+yGAd+XUxXz0Oh4Kem4i6tq29QxQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  pythonImportsCheck = [ "retryrequests" ];
+
+  meta = {
+    description = "Python library that extends requests to retry on failures";
+    homepage = "https://github.com/thombashi/retryrequests";
+    changelog = "https://github.com/thombashi/retryrequests/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dadb21dc45eb..4321bb8f2c94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18583,6 +18583,8 @@ self: super: with self; {
 
   retrying = callPackage ../development/python-modules/retrying { };
 
+  retryrequests = callPackage ../development/python-modules/retryrequests { };
+
   returns = callPackage ../development/python-modules/returns { };
 
   reusables = callPackage ../development/python-modules/reusables { };
