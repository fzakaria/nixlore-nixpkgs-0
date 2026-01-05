From: "Oli" <oli@olillin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvcat: init at 0.1.5
Date: Mon, 05 Jan 2026 00:11:19 +0000
Message-ID: <476993.patch.8daca609723e@nixpkgs.nixlore.dev>
In-Reply-To: <476993@nixpkgs.nixlore.dev>
References: <476993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476993/commits/8daca609723e7f8491bdf7159e1d9b1b54b8f289
X-GitHub-Login: olillin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66a08058a972aefc4d59df9331112de027f7d75e)
---
 pkgs/by-name/nv/nvcat/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvcat/package.nix

diff --git a/pkgs/by-name/nv/nvcat/package.nix b/pkgs/by-name/nv/nvcat/package.nix
new file mode 100644
index 000000000000..3cff0f5cd86d
--- /dev/null
+++ b/pkgs/by-name/nv/nvcat/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "nvcat";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "brianhuster";
+    repo = "nvcat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F23trNMmoifPyOVp5hK+xUM3m96PIBniO9mmyfTMnFE=";
+  };
+
+  vendorHash = "sha256-IZ1+RAKKYG9TblT30FmqMGswnUrzLdrK+haNmqGdGSk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v(.+)"
+    ];
+  };
+
+  meta = {
+    description = "`cat` but with syntax highlighting powered by Neovim";
+    homepage = "https://github.com/brianhuster/nvcat";
+    changelog = "https://github.com/brianhuster/nvcat/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    longDescription = ''
+      A command-line utility that displays files with Neovim's syntax highlighting in the terminal.
+    '';
+    mainProgram = "nvcat";
+    maintainers = with lib.maintainers; [ olillin ];
+  };
+})
