From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uutils-tar: init at 0.0.1-unstable-2026-01-08
Date: Sat, 10 Jan 2026 23:38:38 +0000
Message-ID: <478872.patch.e67bc8716c34@nixpkgs.nixlore.dev>
In-Reply-To: <478872@nixpkgs.nixlore.dev>
References: <478872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478872/commits/e67bc8716c34380606de202398337a43c658b44e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-tar/package.nix

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
new file mode 100644
index 000000000000..31a8d514bc64
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-tar";
+  version = "0.0.1-unstable-2026-01-08";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "tar";
+    rev = "a73ac381d8fd78f8cb05236d26edfdae37a80ee3";
+    hash = "sha256-b8Nzp5zZuULH5YkCexVOPxioPiuauGL4+KarBAdVAd4=";
+  };
+
+  cargoHash = "sha256-UFRe+dBQhsV91tenZY4uqw9gs4ZqbYDtvBeA98dk3po=";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Rust implementation of tar";
+    homepage = "https://github.com/uutils/tar";
+    license = lib.licenses.mit;
+    mainProgram = "tarapp";
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.unix;
+  };
+})
