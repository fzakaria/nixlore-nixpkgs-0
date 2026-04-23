From: "id3v1669" <id3v1669@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waysip: init at 0.6.1
Date: Thu, 23 Apr 2026 02:32:53 +0000
Message-ID: <512624.patch.6692fbf13f10@nixpkgs.nixlore.dev>
In-Reply-To: <512624@nixpkgs.nixlore.dev>
References: <512624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512624/commits/6692fbf13f100198772c45c00637a8643fffbe1f
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waysip/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/wa/waysip/package.nix

diff --git a/pkgs/by-name/wa/waysip/package.nix b/pkgs/by-name/wa/waysip/package.nix
new file mode 100644
index 000000000000..7619f1c1c439
--- /dev/null
+++ b/pkgs/by-name/wa/waysip/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  glib,
+  fetchFromGitHub,
+  nix-update-script,
+  pango,
+  pkg-config,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "waysip";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "waycrate";
+    repo = "waysip";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-QLXiQoL+S4T6RYe5vu2fSERUk/ZjEozXLg3rA3Dpn+Q=";
+  };
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    glib
+    pango
+  ];
+  cargoHash = "sha256-qhPXDeNnyYoH8h5CQvCZ/yHU+xzs+ZNEBVCRdIdguCM=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland native area selector for compositors implementing zwlr_layer_shell";
+    homepage = "https://github.com/waycrate/waysip";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      id3v1669
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "waysip";
+  };
+})
