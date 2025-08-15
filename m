From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bili-live-tool: init at 0.3.9
Date: Fri, 15 Aug 2025 04:37:58 +0000
Message-ID: <433889.patch.33fba9b6ba43@nixpkgs.nixlore.dev>
In-Reply-To: <433889@nixpkgs.nixlore.dev>
References: <433889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433889/commits/33fba9b6ba43838fa6b01fbc0733e04d4ec2174b
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bili-live-tool/package.nix | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/bi/bili-live-tool/package.nix

diff --git a/pkgs/by-name/bi/bili-live-tool/package.nix b/pkgs/by-name/bi/bili-live-tool/package.nix
new file mode 100644
index 000000000000..4e00973669dd
--- /dev/null
+++ b/pkgs/by-name/bi/bili-live-tool/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+let
+  version = "0.3.9";
+in
+python3Packages.buildPythonApplication {
+  pname = "bili-live-tool";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "chenxi-Eumenides";
+    repo = "bilibili_live_tool";
+    tag = "v${version}";
+    hash = "sha256-gNzR9cDy4sixQOSWAXeX5qOoGkaFOjBU//+iHvG0lG8=";
+  };
+
+  postPatch = ''
+    tee >> pyproject.toml <<TOML
+    [tool.setuptools]
+    packages = ["src"]
+    TOML
+  '';
+
+  pyproject = true;
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    image
+    pypinyin
+    qrcode
+    requests
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+    { echo '#!/bin/python'; cat main_cli.py; } > $out/bin/bili-live-tool
+    chmod +x $out/bin/bili-live-tool
+  '';
+
+  nativeCheckInputs = with python3Packages; [ unittestCheckHook ];
+  unittestFlags = [
+    "-s"
+    "unittest"
+    "-v"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to start and stop streaming and getting streaming codes for Bilibili live";
+    homepage = "https://github.com/chenxi-Eumenides/bilibili_live_tool";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "bili-live-tool";
+  };
+}
