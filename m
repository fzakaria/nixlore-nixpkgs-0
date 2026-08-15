From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Sat, 15 Aug 2026 23:05:47 +0000
Message-ID: <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
In-Reply-To: <553148@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148/commits/7f00858a49c4c580b2544ade2d090528a6ba030a
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

motivated by https://github.com/NixOS/nixpkgs/issues/550933
widevine-cdm is now built by extracting Google's official Chrome .deb packages.

widevine-cdm: 151.0.7922.137 -> 152.0.7977.82

widevine-cdm: modify build
---
 .../by-name/wi/widevine-cdm/aarch64-linux.nix |  49 --------
 pkgs/by-name/wi/widevine-cdm/meta.nix         |  14 ---
 pkgs/by-name/wi/widevine-cdm/package.nix      |  97 ++++++++++++++--
 pkgs/by-name/wi/widevine-cdm/update-x86_64.py | 107 ------------------
 pkgs/by-name/wi/widevine-cdm/update.py        | 102 +++++++++++++++++
 pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix |  44 -------
 .../wi/widevine-cdm/x86_64-manifest.json      |   6 -
 7 files changed, 192 insertions(+), 227 deletions(-)
 delete mode 100644 pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
 delete mode 100644 pkgs/by-name/wi/widevine-cdm/meta.nix
 delete mode 100755 pkgs/by-name/wi/widevine-cdm/update-x86_64.py
 create mode 100755 pkgs/by-name/wi/widevine-cdm/update.py
 delete mode 100644 pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
 delete mode 100644 pkgs/by-name/wi/widevine-cdm/x86_64-manifest.json

diff --git a/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix b/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
deleted file mode 100644
index 57d66e73a592..000000000000
--- a/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchFromGitHub,
-  squashfs-tools,
-  python3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "widevine-cdm";
-  version = "${finalAttrs.lacrosVersion}-${builtins.substring 0 7 finalAttrs.widevineInstaller.rev}";
-  lacrosVersion = "120.0.6098.0";
-
-  widevineInstaller = fetchFromGitHub {
-    owner = "AsahiLinux";
-    repo = "widevine-installer";
-    rev = "7a3928fe1342fb07d96f61c2b094e3287588958b";
-    sha256 = "sha256-XI1y4pVNpXS+jqFs0KyVMrxcULOJ5rADsgvwfLF6e0Y=";
-  };
-
-  src = fetchurl {
-    url = "https://commondatastorage.googleapis.com/chromeos-localmirror/distfiles/chromeos-lacros-arm64-squash-zstd-${finalAttrs.lacrosVersion}";
-    hash = "sha256-OKV8w5da9oZ1oSGbADVPCIkP9Y0MVLaQ3PXS3ZBLFXY=";
-  };
-
-  nativeBuildInputs = [
-    squashfs-tools
-    python3
-  ];
-
-  unpackPhase = ''
-    unsquashfs -q $src 'WidevineCdm/*'
-    python3 $widevineInstaller/widevine_fixup.py squashfs-root/WidevineCdm/_platform_specific/cros_arm64/libwidevinecdm.so libwidevinecdm.so
-    cp squashfs-root/WidevineCdm/manifest.json .
-    cp squashfs-root/WidevineCdm/LICENSE LICENSE.txt
-  '';
-
-  # According to widevine-installer: "Hack because Chromium hardcodes a check for this right now..."
-  postInstall = ''
-    install -vD manifest.json "$out/share/google/chrome/WidevineCdm/manifest.json"
-    install -vD LICENSE.txt "$out/share/google/chrome/WidevineCdm/License.txt"
-    install -vD libwidevinecdm.so "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_arm64/libwidevinecdm.so"
-    mkdir -p "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64"
-    touch "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so"
-  '';
-
-  meta = import ./meta.nix lib;
-})
diff --git a/pkgs/by-name/wi/widevine-cdm/meta.nix b/pkgs/by-name/wi/widevine-cdm/meta.nix
deleted file mode 100644
index cd4d52954eec..000000000000
--- a/pkgs/by-name/wi/widevine-cdm/meta.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-lib: {
-  description = "Widevine CDM";
-  homepage = "https://www.widevine.com";
-  sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  license = lib.licenses.unfree;
-  maintainers = with lib.maintainers; [
-    jlamur
-    bearfm
-  ];
-  platforms = [
-    "x86_64-linux"
-    "aarch64-linux"
-  ];
-}
diff --git a/pkgs/by-name/wi/widevine-cdm/package.nix b/pkgs/by-name/wi/widevine-cdm/package.nix
index 11160260b665..703846ecfa9e 100644
--- a/pkgs/by-name/wi/widevine-cdm/package.nix
+++ b/pkgs/by-name/wi/widevine-cdm/package.nix
@@ -1,14 +1,97 @@
 {
   lib,
+  binutils-unwrapped,
   stdenv,
-  callPackage,
+  fetchurl,
+  autoPatchelfHook,
+  glibc,
 }:
 
 let
-  # TODO: update aarch64 to use crx3
-  targets = lib.genAttrs [
-    "aarch64-linux"
-    "x86_64-linux"
-  ] (name: ./. + "/${name}.nix");
+  platformMeta = {
+    x86_64-linux = {
+      debArch = "amd64";
+      platformSpecificTag = "linux_x64";
+      hash = "sha256-1Zh+x0+udCz2rJybs7wDmfyCyDEnwj3790UC8RlK0T0=";
+    };
+    aarch64-linux = {
+      debArch = "arm64";
+      platformSpecificTag = "linux_arm64";
+      hash = "sha256-cS08UGOG1Z3w60lfVw0dhwjMpeI8JnUuEaOHsIBkvBc=";
+    };
+  };
+
+  currentPlatform =
+    platformMeta.${stdenv.hostPlatform.system}
+      or (throw "widevine-cdm isn't supported on ${stdenv.hostPlatform.system}");
 in
-callPackage (targets."${stdenv.hostPlatform.system}" or targets.x86_64-linux) { inherit stdenv; }
+stdenv.mkDerivation (finalAttrs: {
+  pname = "widevine-cdm";
+  version = "4.10.3112.0";
+  googleChromeVersion = "156.0.8078.47";
+
+  src = fetchurl {
+    url = "https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${finalAttrs.googleChromeVersion}-1_${currentPlatform.debArch}.deb";
+    inherit (currentPlatform) hash;
+
+    downloadToTemp = true;
+    recursiveHash = true;
+
+    nativeBuildInputs = [ binutils-unwrapped ];
+
+    postFetch = ''
+      unpackDir="$(mktemp -d)"
+      cd "$unpackDir"
+      ar x "$downloadedFile"
+
+      tar xf data.tar.* \
+        --no-same-owner \
+        --no-same-permissions \
+        --wildcards './opt/google/chrome/WidevineCdm*'
+
+      mv opt/google/chrome/WidevineCdm "$out"
+    '';
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    glibc
+    stdenv.cc.cc.lib
+  ];
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/google/chrome/WidevineCdm"
+    cp -r "$src/." "$out/share/google/chrome/WidevineCdm/"
+
+    mkdir -p "$out/gmp-widevinecdm/system-installed"
+    ln -s "$out/share/google/chrome/WidevineCdm/manifest.json" "$out/gmp-widevinecdm/system-installed/manifest.json"
+    ln -s "$out/share/google/chrome/WidevineCdm/_platform_specific/${currentPlatform.platformSpecificTag}/libwidevinecdm.so" "$out/gmp-widevinecdm/system-installed/libwidevinecdm.so"
+
+    find "$out" -type f -name "*.so" -exec chmod +x {} +
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    description = "Widevine Content Decryption Module";
+    homepage = "https://www.widevine.com";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.attrNames platformMeta;
+    maintainers = with lib.maintainers; [
+      jlamur
+      bearfm
+    ];
+  };
+})
diff --git a/pkgs/by-name/wi/widevine-cdm/update-x86_64.py b/pkgs/by-name/wi/widevine-cdm/update-x86_64.py
deleted file mode 100755
index c255557f62a8..000000000000
--- a/pkgs/by-name/wi/widevine-cdm/update-x86_64.py
+++ /dev/null
@@ -1,107 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3
-
-from __future__ import annotations
-import sys, os, json, base64, re, argparse, urllib.request, time
-from typing import Dict, Optional, Tuple
-from pathlib import Path
-
-DEFAULT_JSON = "https://raw.githubusercontent.com/mozilla-firefox/firefox/refs/heads/main/toolkit/content/gmp-sources/widevinecdm.json"
-ARCH_PATTERNS = {
-    "linux_x86_64": ["Linux_x86_64-gcc3"],
-    "linux_aarch64": ["Linux_aarch64-gcc3"]
-}
-
-def fetch_json(url: str) -> dict:
-    with urllib.request.urlopen(url) as r:
-        return json.load(r)
-
-def hex_to_sri(hexstr: str) -> str:
-    b = bytes.fromhex(hexstr)
-    return "sha512-" + base64.b64encode(b).decode()
-
-def find_widevine_vendor(data: dict) -> dict:
-    vendors = data.get("vendors") or {}
-    for key, value in vendors.items():
-        if "gmp-widevinecdm" in key.lower():
-            return value
-
-    raise SystemExit("ERR: couldn't find a widevine vendor entry in JSON !")
-
-def judge_platforms(platforms: dict, patterns) -> Optional[Tuple[str, dict]]:
-    for plkey, plvalue in platforms.items():
-        if plvalue.get("alias"):
-            continue
-
-        low = plkey.lower()
-        for pat in patterns:
-            if pat.lower() in low:
-                return plkey, plvalue
-
-    return None
-
-def normalize_fileurl(entry: dict) -> Optional[str]:
-    if entry.get("fileUrl"):
-        return entry["fileUrl"]
-
-    m = entry.get("mirrorUrls")
-    if isinstance(m, list) and m:
-        return m[0]
-
-    return None
-
-def extract_ver_from_url(url: str) -> Optional[str]:
-    m = re.search(r'[_-](\d+\.\d+\.\d+\.\d+)[_-]', url)
-    if m:
-        return m.group(1)
-    m = re.search(r'(\d+\.\d+\.\d+\.\d+)', url)
-    return m.group(1) if m else None
-
-def build_entry(pkey: str, pentry: dict) -> dict:
-    url = normalize_fileurl(pentry)
-    hv = pentry.get("hashValue")
-
-    if not url or not hv:
-        raise SystemExit(f"ERR: platform {pkey} is missing a file URL or hash !")
-
-    sri = hex_to_sri(hv)
-    version = extract_ver_from_url(url)
-    return {"platform_key": pkey, "url": url, "sri": sri, "version": version}
-
-def main():
-    WIDEVINE_DIR = Path(__file__).resolve().parent
-    DEFAULT_FILE = WIDEVINE_DIR / "x86_64-manifest.json"
-
-    ap = argparse.ArgumentParser()
-    ap.add_argument("file", type=Path, nargs="?", default=DEFAULT_FILE)
-    ap.add_argument("--json-url", default=DEFAULT_JSON)
-    args = ap.parse_args()
-
-    print(f"# fetching {args.json_url} !", file=sys.stderr)
-    data = fetch_json(args.json_url)
-    vendor = find_widevine_vendor(data)
-    platforms = vendor.get("platforms") or {} # should never be null but moz could forseeably delete it
-    if not platforms:
-        raise SystemExit("ERR: no widevine platforms !")
-
-    results = {}
-    for arch, patterns in ARCH_PATTERNS.items():
-        found = judge_platforms(platforms, patterns)
-        if not found:
-            print(f"# WARN: no platform for {arch}. skipping !", file=sys.stderr)
-            continue
-        pkey, pentry = found
-        print(f"# found {arch} --> {pkey}", file=sys.stderr)
-        entry = build_entry(pkey, pentry)
-        results[arch] = entry
-
-    if not results:
-        raise SystemExit("ERR: no linux platform entries !")
-
-    linux_x64 = results["linux_x86_64"]
-
-    args.file.write_text(json.dumps(linux_x64, indent=2) + "\n", encoding="utf-8")
-    print("# updated", file=sys.stderr)
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/wi/widevine-cdm/update.py b/pkgs/by-name/wi/widevine-cdm/update.py
new file mode 100755
index 000000000000..8fa28e3a8a5f
--- /dev/null
+++ b/pkgs/by-name/wi/widevine-cdm/update.py
@@ -0,0 +1,102 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 nix dpkg
+
+import json
+import re
+import shutil
+import subprocess
+import urllib.request
+import tempfile
+from pathlib import Path
+
+PKG_DIR = Path(__file__).resolve().parent
+PACKAGE_NIX = PKG_DIR / "package.nix"
+
+CHROME_RELEASE_API = "https://chromiumdash.appspot.com/fetch_releases?channel=Stable&platform=Linux&num=1"
+
+def get_latest_chrome_version() -> str:
+    req = urllib.request.Request(
+        CHROME_RELEASE_API,
+        headers={"User-Agent": "Mozilla/5.0 (compatible; nixpkgs-update/1.0)"}
+    )
+    with urllib.request.urlopen(req) as response:
+        data = json.loads(response.read().decode("utf-8"))
+        return data[0]["version"]
+
+def prefetch(url: str) -> tuple[str, str]:
+    with tempfile.TemporaryDirectory() as tmpdir:
+        tmp_path = Path(tmpdir)
+        deb_file = tmp_path / "chrome.deb"
+
+        req = urllib.request.Request(
+            url,
+            headers={"User-Agent": "Mozilla/5.0 (compatible; nixpkgs-update/1.0)"}
+        )
+
+        with urllib.request.urlopen(req) as response, open(deb_file, "wb") as f:
+            shutil.copyfileobj(response, f)
+
+        subprocess.check_call(["ar", "x", str(deb_file)], cwd=tmp_path)
+
+        data_tars = list(tmp_path.glob("data.tar.*"))
+        if not data_tars:
+            raise FileNotFoundError("data.tar.* not in deb archive")
+
+        subprocess.check_call(
+            [
+                "tar",
+                "-xf",
+                str(data_tars[0]),
+                "--no-same-owner",
+                "--no-same-permissions",
+                "--wildcards",
+                "./opt/google/chrome/WidevineCdm*"
+            ],
+            cwd=tmp_path
+        )
+
+        widevine_dir = tmp_path / "opt" / "google" / "chrome" / "WidevineCdm"
+        manifest = json.loads((widevine_dir / "manifest.json").read_text())
+        widevine_version = manifest["version"]
+
+        sri_hash = subprocess.check_output(
+            ["nix", "hash", "path", str(widevine_dir)],
+            text=True
+        ).strip()
+
+        return sri_hash, widevine_version
+
+def main() -> None:
+    chromeVersion = get_latest_chrome_version()
+    print(f"Latest Google Chrome Version: {chromeVersion}")
+
+    deb_urls = {
+        "amd64": f"https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_{chromeVersion}-1_amd64.deb",
+        "arm64": f"https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_{chromeVersion}-1_arm64.deb",
+    }
+
+    print("Prefetching.")
+    hashes: dict[str, str] = {}
+    widevineVersion: str | None = None
+
+    for arch, url in deb_urls.items():
+        print(f"  Prefetching {arch} from {url}")
+        hashes[arch], ver = prefetch(url)
+        if not widevineVersion:
+            widevineVersion = ver
+
+    print(f"Widevine version: {widevineVersion}")
+
+    content = PACKAGE_NIX.read_text()
+
+    content = re.sub(r'version = "[^"]+";', f'version = "{widevineVersion}";', content, count=1)
+    content = re.sub(r'googleChromeVersion = "[^"]+";', f'googleChromeVersion = "{chromeVersion}";', content, count=1)
+
+    content = re.sub(r'(x86_64-linux\s*=\s*\{[^}]*?hash\s*=\s*")[^"]+(";)', rf'\g<1>{hashes["amd64"]}\g<2>', content, flags=re.DOTALL)
+    content = re.sub(r'(aarch64-linux\s*=\s*\{[^}]*?hash\s*=\s*")[^"]+(";)', rf'\g<1>{hashes["arm64"]}\g<2>', content, flags=re.DOTALL)
+
+    _ = PACKAGE_NIX.write_text(content)
+    print("Widevine updated.")
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix b/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
deleted file mode 100644
index 35b83199467b..000000000000
--- a/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  go-crx3,
-}:
-
-let
-  manifest = builtins.fromJSON (builtins.readFile ./x86_64-manifest.json);
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "widevine-cdm";
-  version = manifest.version;
-
-  src = fetchurl {
-    url = manifest.url;
-    hash = manifest.sri;
-  };
-
-  nativeBuildInputs = [ go-crx3 ];
-
-  unpackPhase = ''
-    unpackDir="src"
-    cp "$src" "$unpackDir".crx # go-crx3 doesn't like .crx3 extensions
-    crx3 unpack "$unpackDir".crx
-
-    cd "$unpackDir"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -vD manifest.json $out/share/google/chrome/WidevineCdm/manifest.json
-    install -vD LICENSE $out/share/google/chrome/WidevineCdm/LICENSE.txt
-    install -vD _platform_specific/linux_x64/libwidevinecdm.so $out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update-x86_64.py;
-
-  meta = import ./meta.nix lib;
-})
diff --git a/pkgs/by-name/wi/widevine-cdm/x86_64-manifest.json b/pkgs/by-name/wi/widevine-cdm/x86_64-manifest.json
deleted file mode 100644
index adf237f2acce..000000000000
--- a/pkgs/by-name/wi/widevine-cdm/x86_64-manifest.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  "platform_key": "Linux_x86_64-gcc3",
-  "url": "https://edgedl.me.gvt1.com/edgedl/release2/chrome_component/bywu6vkyg6gmcthxdaetzfkptm_4.10.3050.0/oimompecagnajdejgnnjijobebaeigek_4.10.3050.0_linux_aduyhcxcs7a2znuo6ss5tffn5jpa.crx3",
-  "sri": "sha512-5Xiy7tesiH4T79VZ6RfkiOzkO+tJ20ChM8GPV7+fbtXaVDRTTnD3/Dz07v25x2YWS2VZxRPhc46JnYTXlD1Xeg==",
-  "version": "4.10.3050.0"
-}
