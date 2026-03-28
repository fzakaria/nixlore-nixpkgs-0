From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frida-node-prebuilds: init at 17.8.3-16.7.19
Date: Sat, 28 Mar 2026 01:09:30 +0000
Message-ID: <504271.patch.e42e70cc1fd1@nixpkgs.nixlore.dev>
In-Reply-To: <504271@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271/commits/e42e70cc1fd11e6a696bb58922967ae4e5ac1173
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fr/frida-node-prebuilds/package.nix       |  90 +++++++++++++
 .../by-name/fr/frida-node-prebuilds/update.py | 122 ++++++++++++++++++
 2 files changed, 212 insertions(+)
 create mode 100644 pkgs/by-name/fr/frida-node-prebuilds/package.nix
 create mode 100755 pkgs/by-name/fr/frida-node-prebuilds/update.py

diff --git a/pkgs/by-name/fr/frida-node-prebuilds/package.nix b/pkgs/by-name/fr/frida-node-prebuilds/package.nix
new file mode 100644
index 000000000000..fb76f348f789
--- /dev/null
+++ b/pkgs/by-name/fr/frida-node-prebuilds/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+let
+  # These native bindings must match the Frida npm versions locked by igf.
+  fridaVersion = "17.8.3";
+  frida16Version = "16.7.19";
+
+  assetSystems = {
+    aarch64-darwin = "darwin-arm64";
+    x86_64-darwin = "darwin-x64";
+    aarch64-linux = "linux-arm64";
+    x86_64-linux = "linux-x64";
+  };
+
+  hashes = {
+    aarch64-darwin = {
+      frida = "sha256-YUeJ1dRoeraX5ln3dqt4u/rGbs2DR8wiPs8rCG5zBj4=";
+      frida16 = "sha256-KmDxDXGA6FxFhGY3SNvRriU/SJfXw6XkNOX6O0CtNpY=";
+    };
+    x86_64-darwin = {
+      frida = "sha256-vnCIHUobOGfI83YgVQa6Ke9XUY07xHhCYUxCrONYvEw=";
+      frida16 = "sha256-bnRd2BLK7XJFZvL1aJFNQ/2eI5QrMaKD4o++1/XrE6c=";
+    };
+    aarch64-linux = {
+      frida = "sha256-nl7SbaiJIKc2qM99oNB+J/eHMGYML7LTOya5jAzc5So=";
+      frida16 = "sha256-OImdJ/VGEkPi63TVf08T8N+qo/qxYCofdnatiocMDCc=";
+    };
+    x86_64-linux = {
+      frida = "sha256-MTl8KGSMhJmi8TUXe4gF/YRysnPxOJL+hya4/WAS0ew=";
+      frida16 = "sha256-5+dDsi/3lnyoV4kdwp2r3+/AbdhdUE4HByTDY1tJgok=";
+    };
+  };
+
+  mkSource =
+    version: assetSystem: hash:
+    fetchurl {
+      url = "https://github.com/frida/frida/releases/download/${version}/frida-v${version}-napi-v8-${assetSystem}.tar.gz";
+      inherit hash;
+    };
+
+  sources = lib.mapAttrs (system: assetSystem: {
+    frida = mkSource fridaVersion assetSystem hashes.${system}.frida;
+    frida16 = mkSource frida16Version assetSystem hashes.${system}.frida16;
+  }) assetSystems;
+
+  prebuilds =
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+in
+stdenvNoCC.mkDerivation {
+  pname = "frida-node-prebuilds";
+  version = "${fridaVersion}-${frida16Version}";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/frida/build" "$out/frida16/build"
+
+    tar -xOf ${prebuilds.frida} build/frida_binding.node > "$out/frida/build/frida_binding.node"
+    tar -xOf ${prebuilds.frida16} build/frida_binding.node > "$out/frida16/build/frida_binding.node"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit fridaVersion frida16Version sources;
+    updateScript = ./update.py;
+  };
+
+  meta = {
+    description = "Frida Node.js N-API prebuilt bindings for v17 and v16";
+    homepage = "https://frida.re/";
+    license = with lib.licenses; [
+      lgpl2Only
+      wxWindowsException31
+    ];
+    maintainers = with lib.maintainers; [ caverav ];
+    platforms = lib.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/fr/frida-node-prebuilds/update.py b/pkgs/by-name/fr/frida-node-prebuilds/update.py
new file mode 100755
index 000000000000..8aa4c340d093
--- /dev/null
+++ b/pkgs/by-name/fr/frida-node-prebuilds/update.py
@@ -0,0 +1,122 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p cacert nix python3
+
+import json
+import re
+import subprocess
+from pathlib import Path
+from urllib.request import urlopen
+
+
+ASSETS = {
+    "aarch64-darwin": "darwin-arm64",
+    "x86_64-darwin": "darwin-x64",
+    "aarch64-linux": "linux-arm64",
+    "x86_64-linux": "linux-x64",
+}
+
+VERSION_KEYS = {
+    "frida": "fridaVersion",
+    "frida16": "frida16Version",
+}
+
+
+def run(args):
+    return subprocess.run(args, check=True, stdout=subprocess.PIPE, text=True).stdout.strip()
+
+
+def igf_version(repo_root):
+    return json.loads(
+        run(
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "--json",
+                str(repo_root),
+                "-A",
+                "igf.version",
+            ]
+        )
+    )
+
+
+def locked_versions(repo_root):
+    url = f"https://raw.githubusercontent.com/ChiChou/grapefruit/v{igf_version(repo_root)}/package-lock.json"
+    with urlopen(url, timeout=30) as response:
+        lock = json.load(response)
+
+    return {
+        "frida": lock["packages"]["node_modules/frida"]["version"],
+        "frida16": lock["packages"]["node_modules/frida16"]["version"],
+    }
+
+
+def current_versions(package_nix):
+    return {
+        name: re.search(rf'{key} = "([^"]+)";', package_nix).group(1)
+        for name, key in VERSION_KEYS.items()
+    }
+
+
+def source_hash(url):
+    raw_hash = run(["nix-prefetch-url", "--type", "sha256", url])
+    return run(
+        [
+            "nix",
+            "--extra-experimental-features",
+            "nix-command",
+            "hash",
+            "convert",
+            "--hash-algo",
+            "sha256",
+            "--to",
+            "sri",
+            raw_hash,
+        ]
+    )
+
+
+def release_url(version, asset_system):
+    return f"https://github.com/frida/frida/releases/download/{version}/frida-v{version}-napi-v8-{asset_system}.tar.gz"
+
+
+def replace_version(package_nix, name, version):
+    key = VERSION_KEYS[name]
+    package_nix, count = re.subn(rf'{key} = "[^"]+";', f'{key} = "{version}";', package_nix, count=1)
+    if count != 1:
+        raise RuntimeError(f"Could not update {key}")
+    return package_nix
+
+
+def replace_hash(package_nix, system, name, hash_):
+    pattern = re.compile(rf'({re.escape(system)} = \{{.*?{name} = ")[^"]+(";)', re.DOTALL)
+    package_nix, count = pattern.subn(rf"\1{hash_}\2", package_nix, count=1)
+    if count != 1:
+        raise RuntimeError(f"Could not update {system}.{name}")
+    return package_nix
+
+
+def main():
+    package_path = Path(__file__).with_name("package.nix")
+    repo_root = package_path.parents[4]
+    package_nix = package_path.read_text()
+    current = current_versions(package_nix)
+
+    for name, version in locked_versions(repo_root).items():
+        if current[name] == version:
+            print(f"{name} is up-to-date: {version}")
+            continue
+
+        package_nix = replace_version(package_nix, name, version)
+
+        for system, asset_system in ASSETS.items():
+            url = release_url(version, asset_system)
+            print(f"Prefetching {system}.{name}: {url}")
+            package_nix = replace_hash(package_nix, system, name, source_hash(url))
+
+    package_path.write_text(package_nix)
+
+
+if __name__ == "__main__":
+    main()
