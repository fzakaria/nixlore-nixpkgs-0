From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.humanbound-firewall: init at 0.3.4
Date: Thu, 26 Nov 2026 10:50:04 +0000
Message-ID: <593554.patch.0cd6268b7c81@nixpkgs.nixlore.dev>
In-Reply-To: <593554@nixpkgs.nixlore.dev>
References: <593554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593554/commits/0cd6268b7c81e06944fdb8d32a1168af22db4f2f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multi-tier firewall for AI agents

https://github.com/humanbound/humanbound-firewall
---
 .../humanbound-firewall/default.nix           | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/humanbound-firewall/default.nix

diff --git a/pkgs/development/python-modules/humanbound-firewall/default.nix b/pkgs/development/python-modules/humanbound-firewall/default.nix
new file mode 100644
index 000000000000..2f3842ac16d0
--- /dev/null
+++ b/pkgs/development/python-modules/humanbound-firewall/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  anthropic,
+  buildPythonPackage,
+  fetchFromGitHub,
+  google-generativeai,
+  langchain,
+  nix-update-script,
+  numpy,
+  openai,
+  protobuf,
+  pydantic,
+  pytest-cov-stub,
+  pytest-timeout,
+  pytestCheckHook,
+  pyyaml,
+  requests,
+  sentencepiece,
+  setuptools,
+  torch,
+  transformers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "humanbound-firewall";
+  version = "0.3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "humanbound";
+    repo = "humanbound-firewall";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jSqHJA0zxygFNrKqd69DiWWsVMKrvWWT2hmUr0GXbtE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydantic
+    pyyaml
+    requests
+  ];
+
+  optional-dependencies = {
+    all = [
+      anthropic
+      google-generativeai
+      openai
+      protobuf
+      sentencepiece
+      torch
+      transformers
+    ];
+    anthropic = [ anthropic ];
+    gemini = [ google-generativeai ];
+    openai = [ openai ];
+    tier1 = [
+      protobuf
+      sentencepiece
+      torch
+      transformers
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-timeout
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "humanbound_firewall" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-tier firewall for AI agents";
+    homepage = "https://github.com/humanbound/humanbound-firewall";
+    changelog = "https://github.com/humanbound/humanbound-firewall/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0700e08fcf22..7b4e1f971f79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8231,6 +8231,8 @@ self: super: with self; {
 
   human-readable = callPackage ../development/python-modules/human-readable { };
 
+  humanbound-firewall = callPackage ../development/python-modules/humanbound-firewall { };
+
   humanfriendly = callPackage ../development/python-modules/humanfriendly { };
 
   humanize = callPackage ../development/python-modules/humanize { };
