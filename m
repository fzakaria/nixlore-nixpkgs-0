From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/89] fast-cli-zig: init at 0.3.5
Date: Wed, 04 Mar 2026 22:28:38 +0000
Message-ID: <496714.patch.c2c46e4dba17@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714/commits/c2c46e4dba17c167b7b892df46813863e0d10ae1
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-cli-zig/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/fa/fast-cli-zig/package.nix

diff --git a/pkgs/by-name/fa/fast-cli-zig/package.nix b/pkgs/by-name/fa/fast-cli-zig/package.nix
new file mode 100644
index 000000000000..84d25dbf3544
--- /dev/null
+++ b/pkgs/by-name/fa/fast-cli-zig/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  # fast-cli existed, was removed as noted in aliasses.nix on 2025-11-17. Consider to rename this package after 1 to 2 releases of nixos
+  pname = "fast-cli-zig";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "mikkelam";
+    repo = "fast-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KKjxKQHiSYMaGCfX1+h6DQ809xHh9Yfv8B4PXvr3CwQ=";
+  };
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    hash = "sha256-89ig8lO5Yb9qFlJ1yL3NDDfKeZDl/CeM6qFxT40eOf8=";
+  };
+
+  nativeBuildInputs = [ zig.hook ];
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  doCheck = true;
+  # Tests create a local http server to check the latency functionality
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Command line version of fast.com in ~1.2 MB";
+    homepage = "https://github.com/mikkelam/fast-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dwt ];
+    mainProgram = "fast-cli";
+    inherit (zig.meta) platforms;
+  };
+})
