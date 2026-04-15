From: "Benjamin Lemouzy" <blemouzy.ml@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netwatch: init at 0.11.1
Date: Wed, 15 Apr 2026 16:30:30 +0000
Message-ID: <510347.patch.43e4a9f0df61@nixpkgs.nixlore.dev>
In-Reply-To: <510347@nixpkgs.nixlore.dev>
References: <510347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510347/commits/43e4a9f0df614e50371acb53d2247ef9c08eb0ab
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netwatch/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ne/netwatch/package.nix

diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
new file mode 100644
index 000000000000..9c9a7d70c501
--- /dev/null
+++ b/pkgs/by-name/ne/netwatch/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  libpcap,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "netwatch";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "matthart1983";
+    repo = "netwatch";
+    tag = "v${version}";
+    hash = "sha256-Isv5xtR8NDB6zU45Kfu0JAbe0MHyUYYJStZh0ble0fY=";
+  };
+
+  cargoHash = "sha256-+/GK9now28Ujidp888EQDlturehDv3v2woO9xq5p/3U=";
+
+  buildInputs = [
+    libpcap
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Real-time network diagnostics in your terminal";
+    longDescription = ''
+      Real-time network diagnostics in your terminal.
+      One command, zero config, instant visibility.
+    '';
+    homepage = "https://github.com/matthart1983/netwatch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ blemouzy ];
+    mainProgram = "netwatch";
+  };
+}
