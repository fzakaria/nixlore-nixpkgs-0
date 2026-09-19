From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniffcrack: init at 0-unstable-2026-08-19
Date: Sat, 19 Sep 2026 10:11:02 +0000
Message-ID: <564866.patch.6e68e158bcda@nixpkgs.nixlore.dev>
In-Reply-To: <564866@nixpkgs.nixlore.dev>
References: <564866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564866/commits/6e68e158bcdaf3b276063cb40f41efb8cce00005
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux Wi-Fi assessment tool for WPA/WPA2 handshake capture and
password auditing

https://github.com/THE-M0P/sniffcrack
---
 pkgs/by-name/sn/sniffcrack/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/sn/sniffcrack/package.nix

diff --git a/pkgs/by-name/sn/sniffcrack/package.nix b/pkgs/by-name/sn/sniffcrack/package.nix
new file mode 100644
index 000000000000..69de30cf8ccf
--- /dev/null
+++ b/pkgs/by-name/sn/sniffcrack/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libpcap,
+  vulkan-loader,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sniffcrack";
+  version = "0-unstable-2026-08-19";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "THE-M0P";
+    repo = "sniffcrack";
+    rev = "44b5b5be5fa04143d45382d4130e9fdbb5213eb6";
+    hash = "sha256-9/CbkRk85P/dFNVl8rxEWWSjFwc44vJK1Iv4IXkeVkw=";
+  };
+
+  cargoHash = "sha256-hm+p54vCD+rQtuBtp4e2PPGScp+ijGVkZ14tSoeAaWY=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libpcap
+    vulkan-loader
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linux Wi-Fi assessment tool for WPA/WPA2 handshake capture and password auditing";
+    homepage = "https://github.com/THE-M0P/sniffcrack";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "sniffcrack";
+    platforms = lib.platforms.linux;
+  };
+})
