From: "bdim" <i@bdim.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gamdl: init at 3.8.4
Date: Mon, 11 Aug 2025 17:04:52 +0000
Message-ID: <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872/commits/9c63d3e05291f2b0a74319e9e66f1b99f316b3db
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamdl/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ga/gamdl/package.nix

diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
new file mode 100644
index 000000000000..a2bddb0faf6b
--- /dev/null
+++ b/pkgs/by-name/ga/gamdl/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  rustPlatform,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gamdl";
+  version = "3.8.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "glomatico";
+    repo = "gamdl";
+    tag = version;
+    hash = "sha256-wmshPsxJoV+gXzlY6Fz0oiPl8+QZ6P0K/h4IebxZz7w=";
+  };
+
+  cargoRoot = "gamdl/downloader/ammuxer";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-qUpS+FxPxGt+692epTQLXjN1BsD2Wi0XK6lHnwArpu8=";
+  };
+
+  build-system = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  dependencies = with python3Packages; [
+    async-lru
+    click
+    colorama
+    dataclass-click
+    httpx
+    httpx-retries
+    inquirerpy
+    m3u8
+    mutagen
+    pillow
+    pywidevine
+    structlog
+    yt-dlp
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "gamdl" ];
+
+  meta = {
+    description = "Command-line app for downloading Apple Music songs, music videos and post videos";
+    homepage = "https://github.com/glomatico/gamdl";
+    changelog = "https://github.com/glomatico/gamdl/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bdim404 ];
+    mainProgram = "gamdl";
+    platforms = lib.platforms.all;
+  };
+}
