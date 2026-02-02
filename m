From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reconsentinel: init at 1.0.1
Date: Mon, 02 Feb 2026 01:16:12 +0000
Message-ID: <486113.patch.ebe91d2b57c7@nixpkgs.nixlore.dev>
In-Reply-To: <486113@nixpkgs.nixlore.dev>
References: <486113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486113/commits/ebe91d2b57c72e31d0b009ec9a33e31440c90764
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tools for reconnaissance and OSINT gathering

https://github.com/serene-brew/ReconSentinel
---
 pkgs/by-name/re/reconsentinel/package.nix | 44 +++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/re/reconsentinel/package.nix

diff --git a/pkgs/by-name/re/reconsentinel/package.nix b/pkgs/by-name/re/reconsentinel/package.nix
new file mode 100644
index 000000000000..df6c39152975
--- /dev/null
+++ b/pkgs/by-name/re/reconsentinel/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "reconsentinel";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "serene-brew";
+    repo = "ReconSentinel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yoO0T7+LS/8ORd0nda7FB+B+Kcm6senx58zYEr//8IU=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    dnspython
+    jinja2
+    pyyaml
+    requests
+    rich
+    tldextract
+    typer
+  ];
+
+  pythonImportsCheck = [ "recon_sentinel" ];
+
+  # Project has no test
+  doCheck = false;
+
+  meta = {
+    description = "Tools for reconnaissance and OSINT gathering";
+    homepage = "https://github.com/serene-brew/ReconSentinel";
+    changelog = "https://github.com/serene-brew/ReconSentinel/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "reconsentinel";
+  };
+})
