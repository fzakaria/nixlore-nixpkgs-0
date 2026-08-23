From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] sdroxide: init at 1.4.3 [WiP]
Date: Sun, 23 Aug 2026 21:18:40 +0000
Message-ID: <555859.patch.1b33c80c8271@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859/commits/1b33c80c8271d1fdac88a8faff5fe079d8d7fb74
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdroxide/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdroxide/package.nix

diff --git a/pkgs/by-name/sd/sdroxide/package.nix b/pkgs/by-name/sd/sdroxide/package.nix
new file mode 100644
index 000000000000..861d19d161dc
--- /dev/null
+++ b/pkgs/by-name/sd/sdroxide/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkgconf,
+  alsa-lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sdroxide";
+  version = "1.4.3";
+
+  src = fetchFromGitHub {
+    owner = "dividebysandwich";
+    repo = "sdroxide";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9agV8Y6Vk7CFacm8o6sPJXW23OP+5Ze7kK38QHLmOiU=";
+  };
+
+  buildInputs = [ alsa-lib ];
+  nativeBuildInputs = [ pkgconf ];
+
+  cargoHash = "sha256-u662PZWoIWdMEfUXiViKu+vs2fagCSZ12P2RYXSx2K4=";
+
+  meta = {
+    description = "A native SDR client for many radios, written in Rust, with native and web remote UI";
+    homepage = "https://github.com/dividebysandwich/sdroxide";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      nicoo
+    ];
+  };
+})
