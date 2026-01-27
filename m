From: "kenny" <theozuang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added rustnet
Date: Tue, 27 Jan 2026 21:36:07 +0000
Message-ID: <484518.patch.404235602f60@nixpkgs.nixlore.dev>
In-Reply-To: <484518@nixpkgs.nixlore.dev>
References: <484518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484518/commits/404235602f607835767ea3a90d2be36220e3213a
X-GitHub-Login: 0x545a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/rustnet/default.nix            | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/applications/networking/rustnet/default.nix

diff --git a/pkgs/applications/networking/rustnet/default.nix b/pkgs/applications/networking/rustnet/default.nix
new file mode 100644
index 000000000000..01b6f59bda73
--- /dev/null
+++ b/pkgs/applications/networking/rustnet/default.nix
@@ -0,0 +1,34 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+pkgs.stdenv.mkDerivation rec {
+  pname = "rustnet";
+  version = "0.18.0";
+
+  src = pkgs.fetchurl {
+    url = "https://github.com/domcyrus/rustnet/releases/download/v${version}/rustnet-v${version}-x86_64-unknown-linux-musl.tar.gz";
+    hash = "sha256-yAjemn3Qi0GjTG5u7UEXHBJFTCd6ctVacV5UoAX7bWA=";
+  };
+
+  nativeBuildInputs = with pkgs; [ autoPatchelfHook libcap ];
+
+  buildInputs = with pkgs; [
+    libpcap
+    zlib
+  ];
+
+  sourceRoot = "rustnet-v${version}-x86_64-unknown-linux-musl";
+
+  installPhase = ''
+    runHook preInstall
+    # 1. Install the binary
+    install -m755 -D rustnet $out/bin/rustnet
+    runHook postInstall
+  '';
+
+  meta = with pkgs.lib; {
+    description = "A cross-platform network monitoring terminal UI tool built with Rust.";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/domcyrus/rustnet";
+    platforms = [ "x86_64-linux" ];
+  };
+}
