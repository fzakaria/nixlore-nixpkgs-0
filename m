From: "Mark Roboff" <mark.roboff@bluecircuit.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vm-curator: init at 0.4.9
Date: Sat, 14 Feb 2026 07:56:06 +0000
Message-ID: <490323.patch.a92f7f067f94@nixpkgs.nixlore.dev>
In-Reply-To: <490323@nixpkgs.nixlore.dev>
References: <490323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490323/commits/a92f7f067f94f3d7415512d3497bb147e964436e
X-GitHub-Login: mroboff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/vm/vm-curator/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/vm/vm-curator/package.nix

diff --git a/pkgs/by-name/vm/vm-curator/package.nix b/pkgs/by-name/vm/vm-curator/package.nix
new file mode 100644
index 000000000000..f052d6bd4179
--- /dev/null
+++ b/pkgs/by-name/vm/vm-curator/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  udev,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "vm-curator";
+  version = "0.4.9";
+
+  src = fetchFromGitHub {
+    owner = "mroboff";
+    repo = "vm-curator";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PIpAagUuwduyEUHncjazYFyNqGa1hkZvO+KXJkaKNMM=";
+  };
+
+  cargoHash = "sha256-gk5iFT8lV9/uB3s0/s1//q6G/cPFALXGuaSJpTkigwQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  meta = {
+    description = "TUI application for managing QEMU/KVM virtual machines";
+    homepage = "https://github.com/mroboff/vm-curator";
+    changelog = "https://github.com/mroboff/vm-curator/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mroboff ];
+    mainProgram = "vm-curator";
+    platforms = lib.platforms.linux;
+  };
+})
