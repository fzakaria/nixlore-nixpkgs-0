From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustnet: init at 0.8.0
Date: Mon, 15 Sep 2025 14:48:55 +0000
Message-ID: <443178.patch.48762989eba6@nixpkgs.nixlore.dev>
In-Reply-To: <443178@nixpkgs.nixlore.dev>
References: <443178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443178/commits/48762989eba6a43741d8dcd81fe5b12666d504c1
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustnet/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustnet/package.nix

diff --git a/pkgs/by-name/ru/rustnet/package.nix b/pkgs/by-name/ru/rustnet/package.nix
new file mode 100644
index 000000000000..09dc38129620
--- /dev/null
+++ b/pkgs/by-name/ru/rustnet/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  libpcap,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rustnet";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "domcyrus";
+    repo = "rustnet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x+B9YvxVOGqwdGSCDfnp2uCgDugSEMCGk4sCckhrWr8=";
+  };
+
+  cargoHash = "sha256-4H8nS968mzsxKhxxPJtBBkiS8U80Qqh2A+EmW5IHxec=";
+
+  updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  buildInputs = lib.optionals stdenv.isLinux [ libpcap ];
+
+  meta = {
+    description = "Cross-platform network monitoring terminal UI tool built with Rust";
+    homepage = "https://github.com/domcyrus/rustnet";
+    changelog = "https://github.com/domcyrus/rustnet/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ x123 ];
+    mainProgram = "rustnet";
+  };
+})
