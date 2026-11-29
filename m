From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ollama-exporter: init at 0.1.0
Date: Sun, 29 Nov 2026 18:23:30 +0000
Message-ID: <595163.patch.c93d51aca338@nixpkgs.nixlore.dev>
In-Reply-To: <595163@nixpkgs.nixlore.dev>
References: <595163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595163/commits/c93d51aca3387055b6d1ffc5c458208493b016f8
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama-exporter/package.nix | 51 +++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ol/ollama-exporter/package.nix

diff --git a/pkgs/by-name/ol/ollama-exporter/package.nix b/pkgs/by-name/ol/ollama-exporter/package.nix
new file mode 100644
index 000000000000..9895f9a0a253
--- /dev/null
+++ b/pkgs/by-name/ol/ollama-exporter/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ollama-exporter";
+  version = "0.1.0";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "frcooper";
+    repo = "ollama-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2zgNeXbaNr/aOva++F3kFgRfmxvsu12Zy8SLEGGnBi0=";
+  };
+
+  postPatch = ''
+    sed -i '1i #!/usr/bin/env python3' ollama_exporter.py
+  '';
+
+  dependencies = with python3Packages; [
+    anyio
+    fastapi
+    httpx
+    prometheus-client
+    uvicorn
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ollama_exporter.py $out/bin/ollama-exporter
+
+    runHook postInstall
+  '';
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Prometheus exporter and HTTP proxy for Ollama";
+    homepage = "https://github.com/frcooper/ollama-exporter";
+    changelog = "https://github.com/frcooper/ollama-exporter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ rhoriguchi ];
+    mainProgram = "ollama-exporter";
+  };
+})
