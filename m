From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raccoon-scanner: init at 0.8.5-unstable-2025-06-10
Date: Mon, 05 Jan 2026 11:23:22 +0000
Message-ID: <477116.patch.209a4006f1d0@nixpkgs.nixlore.dev>
In-Reply-To: <477116@nixpkgs.nixlore.dev>
References: <477116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477116/commits/209a4006f1d00875c32b68119bf116856c2289a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for reconnaissance and vulnerability scanning

https://github.com/evyatarmeged/Raccoon
---
 pkgs/by-name/ra/raccoon-scanner/package.nix | 43 +++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ra/raccoon-scanner/package.nix

diff --git a/pkgs/by-name/ra/raccoon-scanner/package.nix b/pkgs/by-name/ra/raccoon-scanner/package.nix
new file mode 100644
index 000000000000..99045aefac5d
--- /dev/null
+++ b/pkgs/by-name/ra/raccoon-scanner/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "raccoon-scanner";
+  version = "0.8.5-unstable-2025-06-10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "evyatarmeged";
+    repo = "Raccoon";
+    rev = "44024abaa6ca420b6b2c6f06285df306f360eb22";
+    hash = "sha256-jcZKjQR92brWcB1+WSKkpoE0V5TLkfDCRu8TQY/hkoc=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    beautifulsoup4
+    click
+    dnspython
+    fake-useragent
+    lxml
+    pysocks
+    requests
+    setuptools
+    xmltodict
+  ];
+
+  # Project has no test
+  doCheck = false;
+
+  meta = {
+    description = "Tool for reconnaissance and vulnerability scanning";
+    homepage = "https://github.com/evyatarmeged/Raccoon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "raccoon";
+  };
+})
