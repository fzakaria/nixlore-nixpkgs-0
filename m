From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabbyapi: init at unstable-2026-01-20
Date: Mon, 02 Feb 2026 11:38:30 +0000
Message-ID: <486245.patch.3cc9e67c46c1@nixpkgs.nixlore.dev>
In-Reply-To: <486245@nixpkgs.nixlore.dev>
References: <486245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486245/commits/3cc9e67c46c19a704e26b9822299a114c3abf35d
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 115 +++++++++++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/ta/tabbyapi/package.nix

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
new file mode 100644
index 000000000000..8c3a41d32181
--- /dev/null
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  nix-update-script,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication {
+  pname = "tabbyapi";
+  version = "0-unstable-2026-01-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "theroyallab";
+    repo = "tabbyAPI";
+    rev = "54e3ea1fb30c48217f82dcb4ab1359f4784da4c8";
+    hash = "sha256-cwxpW4s8LKxS+2A2Grfhx8XaxbfT8U1LG59yhbu1lD8=";
+  };
+
+  build-system = with python3Packages; [
+    packaging
+    setuptools
+    wheel
+  ];
+
+  nativeBuildInputs = with python3Packages; [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "pydantic"
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      fastapi # fastapi-slim
+      pydantic
+      ruamel-yaml
+      rich
+      uvicorn
+      jinja2
+      loguru
+      sse-starlette
+      packaging
+      tokenizers
+      formatron
+      kbnf
+      aiofiles
+      aiohttp
+      async-lru
+      huggingface-hub
+      psutil
+      httptools
+      pillow
+      numpy
+      setuptools
+
+      exllamav2
+      exllamav3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      uvloop
+    ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail 'fastapi-slim' 'fastapi'
+  '';
+
+  optional-dependencies = with python3Packages; {
+    amd = [
+      pytorch-triton-rocm
+      torch
+    ];
+    cu118 = [
+      torch
+    ];
+    cu121 = [
+      flash-attn
+      torch
+    ];
+    dev = [
+      ruff
+    ];
+    extras = [
+      infinity-emb
+      sentence-transformers
+    ];
+  };
+
+  postInstall = ''
+    cp *.py $out/${python3Packages.python.sitePackages}/
+    cp -r {common,endpoints,backends,templates} $out/${python3Packages.python.sitePackages}/
+  '';
+
+  postFixup = ''
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/tabbyapi \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --add-flags "$out/${python3Packages.python.sitePackages}/main.py"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Official API server for Exllama";
+    homepage = "https://github.com/theroyallab/tabbyAPI";
+    license = lib.licenses.agpl3Only;
+    platforms = [
+      "x86_64-windows"
+      "x86_64-linux"
+    ];
+    mainProgram = "tabbyapi";
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+  };
+}
