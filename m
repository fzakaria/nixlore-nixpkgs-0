From: "Marc Zander" <76619468+m4rc2a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sapcli: init at 1.0.0-unstable-2026-10-19
Date: Mon, 19 Oct 2026 22:43:43 +0000
Message-ID: <576151.patch.8e2040c4d04a@nixpkgs.nixlore.dev>
In-Reply-To: <576151@nixpkgs.nixlore.dev>
References: <576151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576151/commits/8e2040c4d04adf74a4d8f420c7e50a7c539dce73
X-GitHub-Login: m4rc2a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sapcli/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/sa/sapcli/package.nix

diff --git a/pkgs/by-name/sa/sapcli/package.nix b/pkgs/by-name/sa/sapcli/package.nix
new file mode 100644
index 000000000000..b443356660c1
--- /dev/null
+++ b/pkgs/by-name/sa/sapcli/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "sapcli";
+  version = "1.0.0-unstable-2026-10-19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jfilak";
+    repo = "sapcli";
+    rev = "767e665d3ce9c51b2da66672dd40f2424c316eeb";
+    hash = "sha256-5g00aw9MqSirbp645tFCcX/eLeMc+b58OoYCLI4K5kA=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=84.0.0" setuptools
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    platformdirs
+    pyodata
+    pyyaml
+    requests
+    truststore
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    export HOME=$(mktemp -d)
+    python -m unittest discover -b -v -s test/unit
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "sap" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Command line interface to SAP products";
+    homepage = "https://github.com/jfilak/sapcli";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "sapcli";
+  };
+})
