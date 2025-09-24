From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuna-profiler: init at 0.5.11
Date: Wed, 24 Sep 2025 10:10:24 +0000
Message-ID: <445755.patch.7db88df84f01@nixpkgs.nixlore.dev>
In-Reply-To: <445755@nixpkgs.nixlore.dev>
References: <445755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445755/commits/7db88df84f017417df0aaa27b8d1d3b82f2e9789
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuna-profiler/package.nix | 60 +++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuna-profiler/package.nix

diff --git a/pkgs/by-name/tu/tuna-profiler/package.nix b/pkgs/by-name/tu/tuna-profiler/package.nix
new file mode 100644
index 000000000000..da8c1c177da4
--- /dev/null
+++ b/pkgs/by-name/tu/tuna-profiler/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchurl,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "tuna-profiler";
+  version = "0.5.11";
+
+  src = fetchFromGitHub {
+    owner = "nschloe";
+    repo = "tuna";
+    tag = "v${version}";
+    hash = "sha256-ugtKa5kN1WzvCtLz/cTr0MnNBMzM7sHWQrfokwHFtCk=";
+  };
+
+  bootstrap-css = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css";
+    hash = "sha256-YvdLHPgkqJ8DVUxjjnGVlMMJtNimJ6dYkowFFvp4kKs=";
+  };
+
+  d3-js = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/d3@7/dist/d3.min.js";
+    hash = "sha256-8glLv2FBs1lyLE/kVOtsSw8OQswQzHr5IfwVj864ZTk=";
+  };
+
+  postPatch = ''
+    mkdir -p tuna/web/static/
+    ln -s ${bootstrap-css} tuna/web/static/bootstrap.min.css
+    ln -s ${d3-js} tuna/web/static/d3.min.js
+  '';
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  pyproject = true;
+
+  # This preCheck makes tests run successfully by adding
+  # tuna to the PATH
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "tuna" ];
+
+  meta = {
+    description = "Visualize Python profile data";
+    homepage = "https://github.com/nschloe/tuna";
+    mainProgram = "tuna";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ b-rodrigues ];
+  };
+}
