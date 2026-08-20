From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vm-curator: init at 1.4.0
Date: Thu, 20 Aug 2026 10:42:00 +0000
Message-ID: <554657.patch.3bf7739b00c9@nixpkgs.nixlore.dev>
In-Reply-To: <554657@nixpkgs.nixlore.dev>
References: <554657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554657/commits/3bf7739b00c99157d510e13c01249523dc5c8ae7
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides a Rust TUI for managing desktop QEMU/KVM virtual machines.
It supersedes an earlier stalled PR (#490323) by implementing the correct CONTRIBUTING.md conventions.

Assisted-by: Antigravity (Gemini 3.1 Pro)
---
 pkgs/by-name/vm/vm-curator/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/vm/vm-curator/package.nix

diff --git a/pkgs/by-name/vm/vm-curator/package.nix b/pkgs/by-name/vm/vm-curator/package.nix
new file mode 100644
index 000000000000..53353c0d9e00
--- /dev/null
+++ b/pkgs/by-name/vm/vm-curator/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  udev,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vm-curator";
+  version = "1.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mroboff";
+    repo = "vm-curator";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W0UsPEsUQfAfnQ6rkgBX1L23Fr2iPQ1Z7la9yzKl1ZA=";
+  };
+
+  cargoHash = "sha256-Z3jT9nz4ezGI36dZla+43NVTS7KP2Yzgk9McukVsLtg=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust TUI for managing desktop QEMU/KVM virtual machines";
+    homepage = "https://github.com/mroboff/vm-curator";
+    changelog = "https://github.com/mroboff/vm-curator/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      rachalaraj
+      mroboff
+    ];
+    mainProgram = "vm-curator";
+    platforms = lib.platforms.linux;
+  };
+})
