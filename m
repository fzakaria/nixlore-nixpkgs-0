From: "Myzel394" <github.7a2op@simplelogin.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config-lsp: init at 0.3.4
Date: Sat, 26 Jul 2025 21:35:09 +0000
Message-ID: <428713.patch.aee3fb3085fc@nixpkgs.nixlore.dev>
In-Reply-To: <428713@nixpkgs.nixlore.dev>
References: <428713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428713/commits/aee3fb3085fceca58e1c39fde45d48d9c7885583
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/config-lsp/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/co/config-lsp/package.nix

diff --git a/pkgs/by-name/co/config-lsp/package.nix b/pkgs/by-name/co/config-lsp/package.nix
new file mode 100644
index 000000000000..54f4931e2cd1
--- /dev/null
+++ b/pkgs/by-name/co/config-lsp/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "config-lsp";
+  version = "0.3.4";
+
+  src = fetchFromGitHub {
+    owner = "Myzel394";
+    repo = "config-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hyz96QChFXmlsC3TIsXJ/+PIx+OdhbipGw9fAHAdnrg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/server";
+
+  vendorHash = "sha256-17DqJvc8KKnyqO7vsJoBgYYBCa0boua2rpsMHZ5esmM=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Finally an LSP for your config files: fstab, aliases, hosts, wireguard, ssh_config, sshd_config";
+    homepage = "https://github.com/Myzel394/config-lsp";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ myzel394 ];
+    mainProgram = "config-lsp";
+  };
+})
