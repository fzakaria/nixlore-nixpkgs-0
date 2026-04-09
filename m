From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.requests-random-user-agent: init at 2025.01.19
Date: Thu, 09 Apr 2026 20:55:20 +0000
Message-ID: <508433.patch.5bfa8ae5a767@nixpkgs.nixlore.dev>
In-Reply-To: <508433@nixpkgs.nixlore.dev>
References: <508433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508433/commits/5bfa8ae5a76791d4c8a23c3b2b88769c59176566
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configures the requests library to randomly select a desktop User-Agent

https://github.com/DavidWittman/requests-random-user-agent
---
 .../requests-random-user-agent/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-random-user-agent/default.nix

diff --git a/pkgs/development/python-modules/requests-random-user-agent/default.nix b/pkgs/development/python-modules/requests-random-user-agent/default.nix
new file mode 100644
index 000000000000..5f7ed47ddc93
--- /dev/null
+++ b/pkgs/development/python-modules/requests-random-user-agent/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pytestCheckHook,
+  pytest-httpbin,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "requests-random-user-agent";
+  version = "2025.01.19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidWittman";
+    repo = "requests-random-user-agent";
+    tag = finalAttrs.version;
+    hash = "sha256-El/aibqEyx5diVTOe/4PEFB7KRfKqUJGPar6j6hZyIc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "requests_random_user_agent" ];
+
+  disabledTests = [
+    # Tests require network access
+    "test_request"
+    "test_request_different_without_session"
+    "test_request_without_session"
+  ];
+
+  meta = {
+    description = "Configures the requests library to randomly select a desktop User-Agent";
+    homepage = "https://github.com/DavidWittman/requests-random-user-agent";
+    changelog = "https://github.com/DavidWittman/requests-random-user-agent/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8350b4d38e44..a3bb8e648149 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16764,6 +16764,10 @@ self: super: with self; {
 
   requests-pkcs12 = callPackage ../development/python-modules/requests-pkcs12 { };
 
+  requests-random-user-agent =
+    callPackage ../development/python-modules/requests-random-user-agent
+      { };
+
   requests-ratelimiter = callPackage ../development/python-modules/requests-ratelimiter { };
 
   requests-toolbelt = callPackage ../development/python-modules/requests-toolbelt { };
