From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerobrew: init at 0.2.1
Date: Sun, 15 Mar 2026 22:03:53 +0000
Message-ID: <500225.patch.e4ee7ee6c663@nixpkgs.nixlore.dev>
In-Reply-To: <500225@nixpkgs.nixlore.dev>
References: <500225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500225/commits/e4ee7ee6c663b29b07e09c32ceb088a3d09dcb3e
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zerobrew/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ze/zerobrew/package.nix

diff --git a/pkgs/by-name/ze/zerobrew/package.nix b/pkgs/by-name/ze/zerobrew/package.nix
new file mode 100644
index 000000000000..15d7b3c170f7
--- /dev/null
+++ b/pkgs/by-name/ze/zerobrew/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  sqlite,
+  xz,
+  zstd,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zerobrew";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "lucasgelfond";
+    repo = "zerobrew";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qBbH4rdpRKYxkX58ljcQMxvo4BFDdTJpvVfjrb/z3fI=";
+  };
+
+  cargoHash = "sha256-vuen++jxNB4fjAR16MN14Z0eQ9ma/SLbGPjMC/7/Ovg=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+    xz
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  meta = {
+    description = "5-20x faster experimental Homebrew alternative";
+    homepage = "https://github.com/lucasgelfond/zerobrew";
+    changelog = "https://github.com/lucasgelfond/zerobrew/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      bsd2
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ isabelroses ];
+    mainProgram = "zb";
+  };
+})
