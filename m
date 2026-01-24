From: "Emilio Perez Juarez" <emiliopeju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hev-socks5-tunnel: init at 2.14.3
Date: Sat, 24 Jan 2026 22:55:13 +0000
Message-ID: <483488.patch.cd835a6dda9e@nixpkgs.nixlore.dev>
In-Reply-To: <483488@nixpkgs.nixlore.dev>
References: <483488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483488/commits/cd835a6dda9e86e9be687078fb061f20213487a3
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple, lightweight tunnel over Socks5 proxy (tun2socks).

Homepage: https://github.com/heiher/hev-socks5-tunnel
---
 pkgs/by-name/he/hev-socks5-tunnel/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/he/hev-socks5-tunnel/package.nix

diff --git a/pkgs/by-name/he/hev-socks5-tunnel/package.nix b/pkgs/by-name/he/hev-socks5-tunnel/package.nix
new file mode 100644
index 000000000000..e9ffed7c4200
--- /dev/null
+++ b/pkgs/by-name/he/hev-socks5-tunnel/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  name = "hev-socks5-tunnel";
+  version = "2.14.3";
+
+  src = fetchFromGitHub {
+    owner = "heiher";
+    repo = name;
+    rev = "${version}";
+    hash = "sha256-0Xcv9hfXOEwndEwy8K5TAQsCSStXkPZ0t7geNohKFGQ=";
+    fetchSubmodules = true;
+  };
+
+  installPhase = ''
+    make install INSTDIR=$out
+  '';
+
+  meta = {
+    description = "A simple, lightweight tunnel over Socks5 proxy (tun2socks)";
+    homepage = "https://github.com/heiher/hev-socks5-tunnel";
+    license = lib.licenses.mit;
+    mainProgram = "hev-socks5-tunnel";
+    maintainers = with lib.maintainers; [ EmilioPeJu ];
+    platforms = lib.platforms.linux;
+  };
+}
