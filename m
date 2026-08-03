From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdenlive-bin: init at 26.04.3
Date: Mon, 03 Aug 2026 05:39:03 +0000
Message-ID: <548684.patch.43a6ee8b1b4b@nixpkgs.nixlore.dev>
In-Reply-To: <548684@nixpkgs.nixlore.dev>
References: <548684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548684/commits/43a6ee8b1b4be84560ca537ee79586fdc9967ff8
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdenlive-bin/package.nix | 56 ++++++++++++++++++++++++
 pkgs/by-name/kd/kdenlive-bin/update.py   | 40 +++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/kd/kdenlive-bin/package.nix
 create mode 100755 pkgs/by-name/kd/kdenlive-bin/update.py

diff --git a/pkgs/by-name/kd/kdenlive-bin/package.nix b/pkgs/by-name/kd/kdenlive-bin/package.nix
new file mode 100644
index 000000000000..33e39f578b21
--- /dev/null
+++ b/pkgs/by-name/kd/kdenlive-bin/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  undmg,
+  kdePackages,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kdenlive-bin";
+  version = "26.04.3";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kdenlive/${lib.versions.majorMinor finalAttrs.version}/macOS/kdenlive-${finalAttrs.version}-arm64.dmg";
+    hash = "sha256-6oLNi4F4lFXJh9n7DUerR/6UlaYyuy1JXDGyfhmZKAI=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    undmg
+  ];
+
+  # Make sure to not break dmg code signature
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R kdenlive.app $out/Applications/
+
+    makeWrapper $out/Applications/kdenlive.app/Contents/MacOS/kdenlive $out/bin/kdenlive
+    makeWrapper $out/Applications/kdenlive.app/Contents/MacOS/kdenlive_render $out/bin/kdenlive_render
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    inherit (kdePackages.kdenlive.meta) description license;
+    homepage = "https://kdenlive.org";
+    downloadPage = "https://kdenlive.org/en/download/";
+    changelog = "https://kdenlive.org/en/releases/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+    mainProgram = "kdenlive";
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/kd/kdenlive-bin/update.py b/pkgs/by-name/kd/kdenlive-bin/update.py
new file mode 100755
index 000000000000..5593d7c58471
--- /dev/null
+++ b/pkgs/by-name/kd/kdenlive-bin/update.py
@@ -0,0 +1,40 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 common-updater-scripts
+
+import re
+import subprocess
+import urllib.request
+
+# Git tags include betas in the same version scheme which seems error prone to filter out
+# Easier to get the info from here
+BASE = "https://download.kde.org/stable/kdenlive"
+
+# e.g "26.04/"
+SERIES = re.compile(r'href="(\d+\.\d+)/"')
+
+# Ignore variant artifacts, e.g "kdenlive-26.04.0-A-arm64.dmg"
+IMAGE = re.compile(r"kdenlive-(\d+(?:\.\d+)*)-arm64\.dmg")
+
+
+def fetch(url):
+    with urllib.request.urlopen(url) as response:
+        return response.read().decode()
+
+
+def newest(pattern, url, what):
+    found = set(pattern.findall(fetch(url)))
+    if not found:
+        raise SystemExit(f"found no {what} at {url}")
+    return max(found, key=lambda v: tuple(int(n) for n in v.split(".")))
+
+
+def main():
+    series = newest(SERIES, f"{BASE}/", "release series")
+    macos = f"{BASE}/{series}/macOS/"
+    version = newest(IMAGE, macos, "macOS disk image")
+    subprocess.run(["update-source-version", "kdenlive-bin", version],
+                   check=True)
+
+
+if __name__ == "__main__":
+    main()
