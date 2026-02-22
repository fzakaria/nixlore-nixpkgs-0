From: "Iwan" <tracnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmstate: 2.2.57 -> 2.2.60
Date: Sun, 22 Feb 2026 20:21:48 +0000
Message-ID: <493123.patch.b063eb7a9426@nixpkgs.nixlore.dev>
In-Reply-To: <493123@nixpkgs.nixlore.dev>
References: <493123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493123/commits/b063eb7a9426403ac22ec48768d6c34aa677bdf2
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmstate/package.nix | 16 +++---
 pkgs/by-name/nm/nmstate/update.py   | 83 +++++++++++++++++++++++++++++
 2 files changed, 91 insertions(+), 8 deletions(-)
 create mode 100755 pkgs/by-name/nm/nmstate/update.py

diff --git a/pkgs/by-name/nm/nmstate/package.nix b/pkgs/by-name/nm/nmstate/package.nix
index c6814571555e..53d8a4d27d8e 100644
--- a/pkgs/by-name/nm/nmstate/package.nix
+++ b/pkgs/by-name/nm/nmstate/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchFromGitHub,
   fetchurl,
   rustPlatform,
   libfaketime,
@@ -8,22 +7,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nmstate";
-  version = "2.2.57";
+  version = "2.2.60";
 
   srcs = [
-    (fetchFromGitHub {
-      owner = "nmstate";
-      repo = "nmstate";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-7X51XmoSwlIrbsdJFfTQ23bhO3bitkHXOObL6JaGpvI=";
+    (fetchurl {
+      url = "https://github.com/nmstate/nmstate/releases/download/v${finalAttrs.version}/nmstate-${finalAttrs.version}.tar.gz";
+      hash = "sha256-k8FXwnuSKWjfxuj2SbrLAChzA+D9g7E88f8VqY+zWZw=";
     })
     (fetchurl {
       url = "https://github.com/nmstate/nmstate/releases/download/v${finalAttrs.version}/nmstate-vendor-${finalAttrs.version}.tar.xz";
-      hash = "sha256-stOHNezPLPjSrt/f3HmhqWMxSaSfOh/hYVGB2+l8Pb4=";
+      hash = "sha256-8NxAX3mPZ3z3u6vU/ddAotXmgLfLCRwukc6J3FzxhKY=";
     })
   ];
   sourceRoot = ".";
   postUnpack = ''
+    mv nmstate-* source
     mv vendor source/rust/
     cd source
   '';
@@ -46,6 +44,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     PREFIX=$out LIBDIR=$out/lib RELEASE=1 SKIP_PYTHON_INSTALL=1 faketime -f "$source_date" make install
   '';
 
+  passthru.updateScript = ./update.py;
+
   meta = {
     description = "Nmstate: A Declarative Network API";
     homepage = "https://nmstate.io/";
diff --git a/pkgs/by-name/nm/nmstate/update.py b/pkgs/by-name/nm/nmstate/update.py
new file mode 100755
index 000000000000..7896fa53cfc9
--- /dev/null
+++ b/pkgs/by-name/nm/nmstate/update.py
@@ -0,0 +1,83 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3
+
+from pathlib import Path
+import argparse
+import urllib.request
+import json
+import subprocess
+import sys
+import base64
+import os
+
+
+thisdir = Path(__file__).parent
+root = Path(__file__).parent.parent.parent.parent.parent
+_GITHUB_TOKEN = os.environ.get('GITHUB_TOKEN', '')
+
+
+def fetch_json(url: str):
+    if _GITHUB_TOKEN and url.startswith('https://api.github.com/'):
+        request = urllib.request.Request(url, headers={'Authentication': f'Bearer {_GITHUB_TOKEN}'})
+    else:
+        request = urllib.request.Request(url)
+    with urllib.request.urlopen(request) as handle:
+        return json.load(handle)
+
+
+def last_version():
+    tag_name = fetch_json('https://api.github.com/repos/nmstate/nmstate/releases/latest')['tag_name']
+    assert tag_name.startswith('v')
+    return tag_name[1:]
+
+
+def github_release(version: str):
+    return fetch_json(f'https://api.github.com/repos/nmstate/nmstate/releases/tags/v{version}')
+
+
+def extract_version_and_hashes():
+    cmd = [
+        'nix-instantiate',
+        '--system',
+        'x86_64-linux',
+        '--eval',
+        '--strict',
+        '--json',
+        '-E',
+        'let pkg = ((import ./.) {}).pkgs.nmstate; in {inherit (pkg) version; srcs = builtins.map (x: {hash = x.hash; url = x.url; }) pkg.srcs;}',
+    ]
+    return json.loads(subprocess.run(cmd, check=True, stdout=subprocess.PIPE, cwd=root).stdout)
+
+
+def digest_to_sri(digest: str) -> str:
+    algo, hash = digest.split(':', 1)
+    b64_hash = base64.b64encode(bytes.fromhex(hash)).decode('ascii')
+    return f"{algo}-{b64_hash}"
+
+
+if __name__ == "__main__":
+    parser = argparse.ArgumentParser()
+    parser.add_argument("version", default=None, nargs='?')
+    args = parser.parse_args()
+    if args.version is None:
+        args.version = last_version()
+    pkg = extract_version_and_hashes()
+    old_version = pkg['version']
+    if old_version == args.version:
+        print('nmstate is up to date')
+        sys.exit(0)
+    print(f"Updating nmstate from {old_version} to {args.version}")
+    new_release = github_release(args.version)
+    old_hashes = {
+        src['url'].rsplit('/', 1)[-1]: src['hash']
+        for src in pkg['srcs']
+    }
+    new_hashes = {
+        asset['name'].replace(args.version, old_version): digest_to_sri(asset['digest'])
+        for asset in new_release['assets']
+    }
+    old_content = (thisdir / 'package.nix').read_text()
+    new_content = old_content.replace(f'version = "{old_version}"', f'version = "{args.version}"')
+    for name, old_hash in old_hashes.items():
+        new_content = new_content.replace(old_hash, new_hashes[name])
+    (thisdir / 'package.nix').write_text(new_content)
