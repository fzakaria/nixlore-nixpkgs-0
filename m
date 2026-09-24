From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire-module-xrdp: init at 0.2
Date: Thu, 24 Sep 2026 21:48:50 +0000
Message-ID: <566658.patch.a0b3eebab416@nixpkgs.nixlore.dev>
In-Reply-To: <566658@nixpkgs.nixlore.dev>
References: <566658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566658/commits/a0b3eebab416701b3f81e60a6e5a7d2dec31f72c
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/pipewire-module-xrdp/package.nix       | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipewire-module-xrdp/package.nix

diff --git a/pkgs/by-name/pi/pipewire-module-xrdp/package.nix b/pkgs/by-name/pi/pipewire-module-xrdp/package.nix
new file mode 100644
index 000000000000..d3e7bb2b68c4
--- /dev/null
+++ b/pkgs/by-name/pi/pipewire-module-xrdp/package.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  pipewire,
+  autoreconfHook,
+  pkg-config,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pipewire-module-xrdp";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "neutrinolabs";
+    repo = "pipewire-module-xrdp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-7UspJxpxFy/W15Hz4mtLCIxx42t+vpnRxNJk67BmWJk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/pipewire-0.3 $out/libexec/pipewire-xrdp-module $out/etc/xdg/autostart
+    install -m 755 src/.libs/*${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/pipewire-0.3
+
+    install -m 755 instfiles/load_pw_modules.sh $out/libexec/pipewire-xrdp-module/pipewire_xrdp_init
+    substituteInPlace $out/libexec/pipewire-xrdp-module/pipewire_xrdp_init \
+      --replace-fail status=0 "status=0; export PIPEWIRE_MODULE_DIR=/run/current-system/sw/lib/pipewire-0.3"
+
+    install -m 644 instfiles/pipewire-xrdp.desktop.in $out/etc/xdg/autostart/pipewire-xrdp.desktop
+    substituteInPlace $out/etc/xdg/autostart/pipewire-xrdp.desktop \
+      --replace-fail @pkglibexecdir@/load_pw_modules.sh $out/libexec/pipewire-xrdp-module/pipewire_xrdp_init
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    pipewire.dev
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "xrdp sink/source pipewire modules";
+    homepage = "https://github.com/neutrinolabs/pipewire-module-xrdp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ i-love-lean ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
