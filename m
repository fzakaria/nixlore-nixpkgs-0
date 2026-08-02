From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootmac: init at 0.7.1
Date: Sun, 02 Aug 2026 13:45:01 +0000
Message-ID: <548415.patch.e56288309931@nixpkgs.nixlore.dev>
In-Reply-To: <548415@nixpkgs.nixlore.dev>
References: <548415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548415/commits/e56288309931f810588d0f63768fd004675d3373
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootmac/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootmac/package.nix

diff --git a/pkgs/by-name/bo/bootmac/package.nix b/pkgs/by-name/bo/bootmac/package.nix
new file mode 100644
index 000000000000..776aed9967ec
--- /dev/null
+++ b/pkgs/by-name/bo/bootmac/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  makeWrapper,
+  gawk,
+  bluez,
+  util-linux,
+  gnugrep,
+  gnused,
+  coreutils,
+  iproute2,
+  udevCheckHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "bootmac";
+  version = "0.7.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.postmarketos.org";
+    owner = "postmarketOS";
+    repo = "bootmac";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-GWvZUC8LKPpOWt1oCr93JHg5+W+0CCiYT63VhpSH1ko=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    makeWrapper
+    udevCheckHook
+  ];
+
+  mesonFlags = [ "-Dsystemd_units=true" ];
+
+  postInstall = ''
+     wrapProgram $out/bin/bootmac \
+       --prefix PATH : ${
+         lib.makeBinPath [
+           gawk
+           bluez
+           util-linux
+           gnugrep
+           gnused
+           coreutils
+           iproute2
+         ]
+       }
+
+    substituteInPlace \
+      $out/lib/systemd/system/bootmac@.service \
+      $out/lib/udev/rules.d/90-bootmac-{bluetooth,wifi}.rules \
+      --replace-fail /usr/bin/bootmac $out/bin/bootmac
+  '';
+
+  meta = {
+    description = "Configure the MAC addresses of WLAN and Bluetooth interfaces at boot";
+    mainProgram = "bootmac";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    platforms = bluez.meta.platforms;
+  };
+})
