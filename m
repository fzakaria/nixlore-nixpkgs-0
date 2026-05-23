From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] embedxpl: init at 3.1.0
Date: Sat, 23 May 2026 23:01:02 +0000
Message-ID: <523480.patch.2c9e35588795@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/2c9e355887957167160ad39a2a4443febabe32e7
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Embedded Device Security Assessment Framework

https://github.com/mrhenrike/EmbedXPL-Forge
---
 pkgs/by-name/em/embedxpl/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/em/embedxpl/package.nix

diff --git a/pkgs/by-name/em/embedxpl/package.nix b/pkgs/by-name/em/embedxpl/package.nix
new file mode 100644
index 000000000000..f01cb4bd46fe
--- /dev/null
+++ b/pkgs/by-name/em/embedxpl/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "embedxpl";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mrhenrike";
+    repo = "EmbedXPL-Forge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C7BTFRvhIjUePXxVmUbZXN2EKi+D/nE220/6ms30yAs=";
+  };
+
+  __structuredAttrs = true;
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    aiohttp
+    colorama
+    paramiko
+    psutil
+    pycryptodome
+    pysnmp
+    python-nmap
+    requests
+    rich
+    scapy
+    telnetlib3
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    all = [
+      numpy
+      pymodbus
+      python-can
+      python-nmap
+      scikit-learn
+    ];
+    at = [ python-can ];
+    hvac = [ pymodbus ];
+    iiot = [ pymodbus ];
+    ml = [
+      numpy
+      scikit-learn
+    ];
+    ml-gpu = [
+      numpy
+      torch
+    ];
+    nse = [ python-nmap ];
+    ot = [ pymodbus ];
+    specialized = [ python-can ];
+    vehicles = [ python-can ];
+  };
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "embedxpl" ];
+
+  meta = {
+    description = "Embedded Device Security Assessment Framework";
+    homepage = "https://github.com/mrhenrike/EmbedXPL-Forge";
+    changelog = "https://github.com/mrhenrike/EmbedXPL-Forge/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "exf";
+  };
+})
