From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] furmark: add update script
Date: Sat, 07 Nov 2026 23:52:28 +0000
Message-ID: <584748.patch.6b4257463270@nixpkgs.nixlore.dev>
In-Reply-To: <584748@nixpkgs.nixlore.dev>
References: <584748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584748/commits/6b425746327002cea3730638646fce8798dcd8ab
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script reads the Geeks3D download page and updates the
per-platform versions, URLs, and hashes.

Assisted-by: OpenCode:deepseek-v4.1-flash
---
 pkgs/by-name/fu/furmark/package.nix |  2 ++
 pkgs/by-name/fu/furmark/update.py   | 46 +++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100755 pkgs/by-name/fu/furmark/update.py

diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
index 2892c7f1db8a..a32a62175467 100644
--- a/pkgs/by-name/fu/furmark/package.nix
+++ b/pkgs/by-name/fu/furmark/package.nix
@@ -116,6 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
+    updateScript = ./update.py;
+
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
       command = "furmark --version";
diff --git a/pkgs/by-name/fu/furmark/update.py b/pkgs/by-name/fu/furmark/update.py
new file mode 100755
index 000000000000..b6c808199a23
--- /dev/null
+++ b/pkgs/by-name/fu/furmark/update.py
@@ -0,0 +1,46 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3
+# i686-linux stays at 2.0.16: upstream no longer ships 32-bit Linux builds.
+import json, os, re, subprocess, sys, tempfile, urllib.request
+from pathlib import Path
+
+root = subprocess.check_output(
+    ["git", "rev-parse", "--show-toplevel"], text=True
+).strip()
+path = Path(root, "pkgs/by-name/fu/furmark/package.nix")
+old = text = path.read_text()
+get = lambda url: urllib.request.urlopen(url, timeout=30)
+parse = lambda version: tuple(map(int, version.split(".")))
+page = get("https://www.geeks3d.com/furmark/downloads/").read().decode()
+
+for system, arch in {"x86_64-linux": "linux64", "aarch64-linux": "arm64"}.items():
+    show_id, new = re.search(rf'/dl/show/(\d+)"[^>]*>v([\d.]+) - {arch}', page).groups()
+    current = re.search(rf'"{system}" = "([\d.]+)";', text)[1]
+    if parse(new) <= parse(current):
+        print(f"{system}: {current} is up to date (upstream: {new})")
+        continue
+    url = get(f"https://www.geeks3d.com/dl/get/{show_id}").geturl()
+    if not url.startswith("https://gpumagick.com/"):
+        sys.exit(f"error: unexpected URL: {url}")
+    prefetch = [
+        "nix",
+        "--extra-experimental-features",
+        "nix-command",
+        "store",
+        "prefetch-file",
+        "--json",
+        url,
+    ]
+    hash = json.loads(subprocess.check_output(prefetch))["hash"]
+    text = text.replace(f'"{system}" = "{current}";', f'"{system}" = "{new}";', 1)
+    pattern = rf'("{system}" = \{{.*?url = ")[^"]*(";\s*hash = ")[^"]*'
+    text, count = re.subn(pattern, rf"\g<1>{url}\g<2>{hash}", text, count=1, flags=re.S)
+    if count != 1:
+        sys.exit(f"error: no sources for {system}")
+    print(f"{system}: {current} -> {new}")
+
+if text != old:
+    with tempfile.NamedTemporaryFile("w", dir=path.parent, delete=False) as tmp:
+        tmp.write(text)
+    os.chmod(tmp.name, path.stat().st_mode)
+    os.replace(tmp.name, path)
