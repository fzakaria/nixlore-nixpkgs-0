From: "Paulchen" <lukas.23022005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btp-cli: init at 2.116.2
Date: Mon, 24 Aug 2026 14:50:30 +0000
Message-ID: <556101.patch.8c36fc40b8ea@nixpkgs.nixlore.dev>
In-Reply-To: <556101@nixpkgs.nixlore.dev>
References: <556101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556101/commits/8c36fc40b8ea546447cde6f5fde2515a82a83f55
X-GitHub-Login: paulchen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btp-cli/manifest.json | 21 ++++++
 pkgs/by-name/bt/btp-cli/package.nix   | 80 ++++++++++++++++++++++
 pkgs/by-name/bt/btp-cli/update.py     | 99 +++++++++++++++++++++++++++
 3 files changed, 200 insertions(+)
 create mode 100644 pkgs/by-name/bt/btp-cli/manifest.json
 create mode 100644 pkgs/by-name/bt/btp-cli/package.nix
 create mode 100755 pkgs/by-name/bt/btp-cli/update.py

diff --git a/pkgs/by-name/bt/btp-cli/manifest.json b/pkgs/by-name/bt/btp-cli/manifest.json
new file mode 100644
index 000000000000..03f4af6c6a16
--- /dev/null
+++ b/pkgs/by-name/bt/btp-cli/manifest.json
@@ -0,0 +1,21 @@
+{
+  "version": "2.116.2",
+  "platforms": {
+    "aarch64-darwin": {
+      "url": "https://tools.hana.ondemand.com/additional/btp-cli-darwin-arm64-2.116.2.tar.gz",
+      "hash": "2a76cc51f6e7e7f9f80e50fd9c914ee46e1475426eae678d93449f50accf11ce"
+    },
+    "aarch64-linux": {
+      "url": "https://tools.hana.ondemand.com/additional/btp-cli-linux-arm64-2.116.2.tar.gz",
+      "hash": "43c9b76badc13b4a01dc01a91f96d5858b31cc356477970d847f22940ffd58f9"
+    },
+    "x86_64-darwin": {
+      "url": "https://tools.hana.ondemand.com/additional/btp-cli-darwin-amd64-2.116.2.tar.gz",
+      "hash": "51fb4de1dc639064c399db0bb8911dd73f075fdc8b66e4fcdace0d8694056f0c"
+    },
+    "x86_64-linux": {
+      "url": "https://tools.hana.ondemand.com/additional/btp-cli-linux-amd64-2.116.2.tar.gz",
+      "hash": "9cd22d6241636d3a57174980e8ccb06c84a320a0bd36d4007f4e68e5203a59fb"
+    }
+  }
+}
diff --git a/pkgs/by-name/bt/btp-cli/package.nix b/pkgs/by-name/bt/btp-cli/package.nix
new file mode 100644
index 000000000000..40ba93518c55
--- /dev/null
+++ b/pkgs/by-name/bt/btp-cli/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  installShellFiles,
+  makeBinaryWrapper,
+  autoPatchelfHook,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+let
+  inherit (stdenv.hostPlatform) system;
+
+  manifest = lib.importJSON ./manifest.json;
+  platformManifestEntry = manifest.platforms.${system};
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "btp-cli";
+  inherit (manifest) version;
+
+  src = fetchurl {
+    url = platformManifestEntry.url;
+    sha256 = platformManifestEntry.hash;
+    curlOptsList = [
+      "--cookie"
+      "eula_3_2_agreed=tools.hana.ondemand.com/developer-license-3_2.txt"
+    ];
+    meta.license = lib.licenses.unfree;
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd btp \
+      --bash <($out/bin/btp --autocomplete=init:bash) \
+      --zsh  <($out/bin/btp --autocomplete=init:zsh)
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp ./btp $out/bin/btp
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    description = "CLI tool for the SAP Business Technology Platform";
+    homepage = "https://tools.hana.ondemand.com/#cloud-btpcli";
+    license = {
+      fullName = "SAP Developer License";
+      free = false;
+      url = "https://tools.hana.ondemand.com/developer-license-3_2.txt";
+    };
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.attrNames manifest.platforms;
+    maintainers = [ ];
+    mainProgram = "btp";
+  };
+})
diff --git a/pkgs/by-name/bt/btp-cli/update.py b/pkgs/by-name/bt/btp-cli/update.py
new file mode 100755
index 000000000000..f5d8a3c26a6b
--- /dev/null
+++ b/pkgs/by-name/bt/btp-cli/update.py
@@ -0,0 +1,99 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ ps.requests ])"
+import hashlib
+import json
+import os
+import pathlib
+import re
+import sys
+
+import requests
+
+URL = "https://tools.hana.ondemand.com"
+PACKAGE_NAME = "btp-cli"
+
+VERSION_PATTERN = re.compile(
+    r"btp-cli-(?:linux|darwin)-(?:arm|amd)64-(\d+\.\d+\.\d+).tar.gz"
+)
+
+response = requests.get(URL)
+text = response.text
+
+VERSION = max(
+    list(set(VERSION_PATTERN.findall(text))),
+    key=lambda v: tuple(map(int, v.split("."))),
+)
+
+with open(
+    os.path.join(pathlib.Path(__file__).parent, "manifest.json"),
+    "r",
+    encoding="utf-8",
+) as f:
+    manifest_data = json.load(f)
+
+if manifest_data["version"] == VERSION:
+    print(f"Package {PACKAGE_NAME} is already up to date.")
+    sys.exit(0)
+
+manifest_data["version"] = VERSION
+
+DOWNLOAD_BASE_URL = f"{URL}/additional"
+
+DARWIN_ARM64_DOWNLOAD_URL = f"{DOWNLOAD_BASE_URL}/btp-cli-darwin-arm64-{VERSION}.tar.gz"
+DARWIN_X64_DOWNLOAD_URL = f"{DOWNLOAD_BASE_URL}/btp-cli-darwin-amd64-{VERSION}.tar.gz"
+LINUX_ARM64_DOWNLOAD_URL = f"{DOWNLOAD_BASE_URL}/btp-cli-linux-arm64-{VERSION}.tar.gz"
+LINUX_X64_DOWNLOAD_URL = f"{DOWNLOAD_BASE_URL}/btp-cli-linux-amd64-{VERSION}.tar.gz"
+
+DARWIN_ARM64_SHA1_URL = f"{DARWIN_ARM64_DOWNLOAD_URL}.sha1"
+DARWIN_X64_SHA1_URL = f"{DARWIN_X64_DOWNLOAD_URL}.sha1"
+LINUX_ARM64_SHA1_URL = f"{LINUX_ARM64_DOWNLOAD_URL}.sha1"
+LINUX_X64_SHA1_URL = f"{LINUX_X64_DOWNLOAD_URL}.sha1"
+
+PLATFORMS = {
+    "aarch64-darwin": {
+        "download_url": DARWIN_ARM64_DOWNLOAD_URL,
+        "hash": DARWIN_ARM64_SHA1_URL,
+    },
+    "aarch64-linux": {
+        "download_url": LINUX_ARM64_DOWNLOAD_URL,
+        "hash": LINUX_ARM64_SHA1_URL,
+    },
+    "x86_64-darwin": {
+        "download_url": DARWIN_X64_DOWNLOAD_URL,
+        "hash": DARWIN_X64_SHA1_URL,
+    },
+    "x86_64-linux": {
+        "download_url": LINUX_X64_DOWNLOAD_URL,
+        "hash": LINUX_X64_SHA1_URL,
+    },
+}
+
+for platform, data in PLATFORMS.items():
+    download_url = data["download_url"]
+    hash_value_url = data["hash"]
+
+    cookies = {"eula_3_2_agreed": "tools.hana.ondemand.com/developer-license-3_2.txt"}
+
+    response = requests.get(download_url, cookies=cookies)
+    download_sha1 = hashlib.sha1(response.content).hexdigest()
+    download_sha256 = hashlib.sha256(response.content).hexdigest()
+
+    response = requests.get(hash_value_url)
+    sha1 = response.text.strip()
+
+    if download_sha1 != sha1:
+        print(f"SHA1 mismatch for {platform}: {download_sha1} != {sha1}")
+        manifest_data["platforms"][platform] = {}
+        continue
+
+    manifest_data["platforms"][platform] = {
+        "url": download_url,
+        "hash": download_sha256,
+    }
+
+with open(
+    os.path.join(pathlib.Path(__file__).parent, "manifest.json"),
+    "w",
+    encoding="utf-8",
+) as f:
+    f.write(json.dumps(manifest_data, indent=2) + "\n")
