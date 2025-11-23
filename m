From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] framework-led-matrix-monitor: init at 2.1.3
Date: Sun, 23 Nov 2025 13:30:45 +0000
Message-ID: <464268.patch.befb9737b560@nixpkgs.nixlore.dev>
In-Reply-To: <464268@nixpkgs.nixlore.dev>
References: <464268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464268/commits/befb9737b560a90fd848761a11e94b4fa70b0b4b
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Framework Laptop 16 LED matrix system monitor. Upstream
pyproject metadata still describes the pre-2.0 layout, so the expression
installs the led_mon package and wraps led-matrix-monitor.
---
 .../framework-led-matrix-monitor/package.nix  | 93 +++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/fr/framework-led-matrix-monitor/package.nix

diff --git a/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix b/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix
new file mode 100644
index 000000000000..2f39cd0a242c
--- /dev/null
+++ b/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  inputmodule-control,
+  pulseaudio,
+}:
+
+python3.pkgs.buildPythonApplication (
+  finalAttrs:
+  let
+    runtimeDeps = with python3.pkgs; [
+      evdev
+      numpy
+      psutil
+      pulsectl
+      pynput
+      pyserial
+      python-dotenv
+      pyyaml
+      requests
+      scipy
+      sounddevice
+    ];
+  in
+  {
+    pname = "framework-led-matrix-monitor";
+    version = "2.1.3";
+    pyproject = false;
+
+    src = fetchFromGitHub {
+      owner = "timoteuszelle";
+      repo = "led-matrix";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-E9sSK+H42DtLi+KGKnbGf5j5iM6rucMtckCtu5RkTjg=";
+    };
+
+    dependencies = runtimeDeps;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    # pyproject.toml still lists the pre-2.0 flat modules, so setuptools does
+    # not install led_mon. Copy the package and wrap the real entry point.
+    dontWrapPythonPrograms = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      site="$out/${python3.sitePackages}"
+      mkdir -p "$site" "$out/bin" "$out/share/framework-led-matrix-monitor"
+      cp -r led_mon main.py "$site/"
+      cp led_mon/config.yaml "$out/share/framework-led-matrix-monitor/config.example.yaml"
+      cp .env-example "$out/share/framework-led-matrix-monitor/.env-example"
+
+      makeWrapper ${lib.getExe (python3.withPackages (_: runtimeDeps))} $out/bin/led-matrix-monitor \
+        --add-flags "$site/main.py" \
+        --prefix PYTHONPATH : "$site" \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            inputmodule-control
+            pulseaudio
+          ]
+        }
+
+      runHook postInstall
+    '';
+
+    # tests/ only contains a NixOS module fixture, not a Python test suite.
+    doCheck = false;
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "System monitor for Framework 16 LED matrix modules";
+      homepage = "https://github.com/timoteuszelle/led-matrix";
+      changelog = "https://github.com/timoteuszelle/led-matrix/blob/v${finalAttrs.version}/VERSION.md";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ timoteuszelle ];
+      platforms = lib.platforms.linux;
+      mainProgram = "led-matrix-monitor";
+      longDescription = ''
+        Displays live CPU, memory, battery, disk, network, temperature, and fan
+        readings on Framework Laptop 16 LED matrix panels. Plugins add an audio
+        equalizer and a time and weather display.
+
+        IP-based weather lookup needs the Python package iplocate, which is not
+        packaged in nixpkgs. Zip code and latitude/longitude lookups still work.
+      '';
+    };
+  }
+)
