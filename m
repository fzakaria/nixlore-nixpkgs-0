From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xiaomi-cloud-tokens-extractor: init at 1.4.0
Date: Sat, 06 Sep 2025 05:39:03 +0000
Message-ID: <440592.patch.0c893cb64411@nixpkgs.nixlore.dev>
In-Reply-To: <440592@nixpkgs.nixlore.dev>
References: <440592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440592/commits/0c893cb64411565a7097d3f0c43b1b7f516c51bc
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xiaomi-cloud-tokens-extractor/package.nix | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix

diff --git a/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix b/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix
new file mode 100644
index 000000000000..3af301eb8c86
--- /dev/null
+++ b/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+let
+  pname = "xiaomi-cloud-tokens-extractor";
+  version = "1.4.0";
+in
+python3Packages.buildPythonApplication {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "PiotrMachowski";
+    repo = "Xiaomi-cloud-tokens-extractor";
+    tag = "v${version}";
+    hash = "sha256-ssaNjYB4JkshnMtPjxdiTOa80O3f69ytPLvjRqzx20o=";
+  };
+
+  pyproject = false;
+
+  dependencies = with python3Packages; [
+    requests
+    pycryptodome
+    charset-normalizer
+    pillow
+    colorama
+  ];
+
+  dontBuild = true;
+  doCheck = false;
+
+  postPatch = ''
+    chmod +x token_extractor.py
+
+    # Add shebang so we can patch it
+    sed -i -e '1i#!/usr/bin/python' token_extractor.py
+    patchShebangs token_extractor.py
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp token_extractor.py "$out/bin/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/PiotrMachowski/Xiaomi-cloud-tokens-extractor";
+    description = "Retrieves tokens for all devices connected to Xiaomi cloud and encryption keys for BLE devices";
+    mainProgram = "token_extractor.py";
+    maintainers = with lib.maintainers; [ MakiseKurisu ];
+    license = lib.licenses.mit;
+  };
+}
