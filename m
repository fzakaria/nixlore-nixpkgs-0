From: "Yuri" <hi@yuri.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tiddl: init at 3.4.4
Date: Thu, 15 Oct 2026 00:09:08 +0000
Message-ID: <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
In-Reply-To: <574197@nixpkgs.nixlore.dev>
References: <574197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574197/commits/ba9e28c3df2ccf4109ec562409e15b1e9149f317
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiddl/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ti/tiddl/package.nix

diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
new file mode 100644
index 000000000000..3dc7476beead
--- /dev/null
+++ b/pkgs/by-name/ti/tiddl/package.nix
@@ -0,0 +1,56 @@
+{
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+  lib,
+  ...
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tiddl";
+  version = "3.4.4";
+  src = fetchFromGitHub {
+    owner = "oskvr37";
+    repo = "tiddl";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-wwcdGGIyBhybToHPw+6G+sMZwtJiTOHpYQpqt2MrKtE=";
+  };
+
+  pyproject = true;
+  pythonImportsCheck = "tiddl";
+  build-system = [ python3Packages.uv ];
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+    uv
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    aiofiles
+    aiohttp
+    m3u8
+    mutagen
+    pydantic
+    requests
+    requests-cache
+    typer
+  ];
+
+  env = {
+    UV_NO_MANAGED_PYTHON = "1";
+    UV_SYSTEM_PYTHON = true;
+    UV_PYTHON_DOWNLOADS = "never";
+    UV_OFFLINE = "1";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/oskvr37/tiddl";
+    description = "Download tracks and videos from Tidal with max quality.";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.yuri-becker ];
+    platforms = lib.platforms.all;
+    mainProgram = "tiddl";
+  };
+})
