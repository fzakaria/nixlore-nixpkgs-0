From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdrtop: init at 0.8.2
Date: Tue, 01 Dec 2026 21:25:55 +0000
Message-ID: <596286.patch.5c5baf2c7f2b@nixpkgs.nixlore.dev>
In-Reply-To: <596286@nixpkgs.nixlore.dev>
References: <596286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596286/commits/5c5baf2c7f2bb592021d92f90af1bab2884dde1d
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Codex (GPT-6.1-Sol)
---
 pkgs/by-name/sd/sdrtop/package.nix | 77 ++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdrtop/package.nix

diff --git a/pkgs/by-name/sd/sdrtop/package.nix b/pkgs/by-name/sd/sdrtop/package.nix
new file mode 100644
index 000000000000..2fd614fd345e
--- /dev/null
+++ b/pkgs/by-name/sd/sdrtop/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  installShellFiles,
+  rtl-sdr,
+  hackrf,
+  airspy,
+  airspyhf,
+  soapysdr,
+  libusb1,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sdrtop";
+  version = "0.8.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "musithang";
+    repo = "sdrtop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dHXi7z3/3cFuWh2vHTikpsu+QXzgyTxLS5VTf4gwh9E=";
+  };
+
+  cargoHash = "sha256-PoamlInsjq0+XOeXe1L2p67ubtc4zEtaVrKAkTzz/PQ=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  postPatch = ''
+    # The process test moved to monas but still expects the old crate's name.
+    substituteInPlace crates/monas/src/hardware/usb/linux.rs \
+      --replace-fail 'c.contains("sdrtop")' 'c.contains(env!("CARGO_PKG_NAME"))'
+  '';
+
+  cargoBuildFlags = [
+    "--bin"
+    "sdrtop"
+    "--bin"
+    "monasd"
+  ];
+
+  postInstall = ''
+    installManPage target/man/sdrtop.1 target/man/monasd.1
+    install -Dm644 packaging/monasd.service $out/lib/systemd/system/monasd.service
+    substituteInPlace $out/lib/systemd/system/monasd.service \
+      --replace-fail /usr/local/bin/monasd $out/bin/monasd
+
+    # Hardware libraries are dlopened by name, with no link-time dependencies.
+    for program in sdrtop monasd; do
+      wrapProgram $out/bin/$program \
+        --prefix LD_LIBRARY_PATH : ${
+          lib.makeLibraryPath [
+            rtl-sdr
+            hackrf
+            airspy
+            airspyhf
+            soapysdr
+            libusb1
+          ]
+        }
+    done
+  '';
+
+  meta = {
+    description = "Terminal SDR monitor with live spectrum, waterfall and signal diagnostics";
+    homepage = "https://github.com/musithang/sdrtop";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jtrv ];
+    mainProgram = "sdrtop";
+    platforms = lib.platforms.linux;
+  };
+})
