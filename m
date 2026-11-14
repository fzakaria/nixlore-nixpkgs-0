From: "klein.c" <kleindotc@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffmt: init at 0.5.0
Date: Sat, 14 Nov 2026 14:21:56 +0000
Message-ID: <588192.patch.7bdd382164c7@nixpkgs.nixlore.dev>
In-Reply-To: <588192@nixpkgs.nixlore.dev>
References: <588192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588192/commits/7bdd382164c7d9af3b073540340a7efd814e5703
X-GitHub-Login: kleindotc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: klein.c <kleindotc@proton.me>
---
 pkgs/by-name/ff/ffmt/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ff/ffmt/package.nix

diff --git a/pkgs/by-name/ff/ffmt/package.nix b/pkgs/by-name/ff/ffmt/package.nix
new file mode 100644
index 000000000000..d31ea56c3d76
--- /dev/null
+++ b/pkgs/by-name/ff/ffmt/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ffmt";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sbryngelson";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sQqynSe5lxo6BLtNdiJPfuxTEb2Fmg4kJvuFd5rKJz0=";
+  };
+
+  cargoHash = "sha256-vK203JR8gq/KfaSNilXU7dKHLasMCglSNyvVt6roy5s=";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, configurable Fortran formatter with Fypp, Doxygen, and OpenACC/OpenMP support";
+    homepage = "https://github.com/sbryngelson/ffmt";
+    changelog = "https://github.com/sbryngelson/ffmt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "ffmt";
+    maintainers = with lib.maintainers; [ kleindotc ];
+    platforms = lib.platforms.unix;
+  };
+})
