From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] ipp-usb3: init at v0.9.34
Date: Thu, 02 Jul 2026 19:21:47 +0000
Message-ID: <537916.patch.e87238cfcf3d@nixpkgs.nixlore.dev>
In-Reply-To: <537916@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916/commits/e87238cfcf3d26fea6c0188911af1769c5c6ac3d
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipp-usb3/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ip/ipp-usb3/package.nix

diff --git a/pkgs/by-name/ip/ipp-usb3/package.nix b/pkgs/by-name/ip/ipp-usb3/package.nix
new file mode 100644
index 000000000000..96fa0bc4a448
--- /dev/null
+++ b/pkgs/by-name/ip/ipp-usb3/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  libusb1,
+  avahi,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ipp-usb";
+  version = "0.9.34";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "ipp-usb";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-4xZf8Q1MfQcB13vHRdb8dQyZWrwnJzubdi+zln1lRc8=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = null;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libusb1
+    avahi
+  ];
+
+  strictDeps = true;
+
+  env.CGO_ENABLED = "1";
+
+  postInstall = ''
+    install -Dm444 ipp-usb.conf -t "$out/share/ipp-usb"
+    install -Dm444 ipp-usb.8 -t "$out/share/man/man8"
+    cp -r ipp-usb-quirks "$out/share/ipp-usb/quirks"
+
+    install -Dm444 systemd-udev/*.rules -t "$out/lib/udev/rules.d"
+    install -Dm444 systemd-udev/*.service -t "$out/lib/systemd/system"
+  '';
+
+  meta = {
+    description = "HTTP reverse proxy exposing IPP-over-USB printers/scanners as local IPP/eSCL services";
+    homepage = "https://github.com/OpenPrinting/ipp-usb";
+    license = lib.licenses.bsd2;
+    mainProgram = "ipp-usb";
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
