From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luminaut: init at 0.13.2
Date: Fri, 26 Dec 2025 09:13:17 +0000
Message-ID: <474283.patch.1c590c0777ba@nixpkgs.nixlore.dev>
In-Reply-To: <474283@nixpkgs.nixlore.dev>
References: <474283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474283/commits/1c590c0777ba6017f3b858a8a0c2fe6586b5cf1e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to detect exposure of resources deployed in AWS

https://github.com/luminaut-org/luminaut
---
 pkgs/by-name/lu/luminaut/package.nix | 66 ++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/lu/luminaut/package.nix

diff --git a/pkgs/by-name/lu/luminaut/package.nix b/pkgs/by-name/lu/luminaut/package.nix
new file mode 100644
index 000000000000..83e2debe0337
--- /dev/null
+++ b/pkgs/by-name/lu/luminaut/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  nmap,
+  python3,
+  whatweb,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "luminaut";
+  version = "0.13.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "luminaut-org";
+    repo = "luminaut";
+    tag = "v${version}";
+    hash = "sha256-TPb/Rk1cLCwItfsv/R2qyixCXA8aNnltiGePjdpO6GM=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = with python3.pkgs; [ hatchling ];
+
+  dependencies = [
+    nmap
+    whatweb
+  ]
+  ++ (with python3.pkgs; [
+    boto3
+    google-cloud-compute
+    google-cloud-logging
+    google-cloud-run
+    orjson
+    python3-nmap
+    rich
+    shodan
+    tqdm
+  ]);
+
+  nativeCheckInputs = with python3.pkgs; [
+    moto
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "luminaut" ];
+
+  disabledTests = [
+    # Tests require setting a region
+    "test_explore_region"
+    "test_list_security_group_rules"
+    "test_setup_client_region"
+    "test_skip_resource"
+    "test_discover_public_ips_only_runs_if_aws_enabled"
+  ];
+
+  meta = {
+    description = "Tool to detect exposure of resources deployed in AWS";
+    homepage = "https://github.com/luminaut-org/luminaut";
+    changelog = "https://github.com/luminaut-org/luminaut/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "luminaut";
+  };
+}
