From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiff: init at 0.1.0
Date: Sun, 02 Aug 2026 21:14:44 +0000
Message-ID: <548569.patch.c790ea9af06a@nixpkgs.nixlore.dev>
In-Reply-To: <548569@nixpkgs.nixlore.dev>
References: <548569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548569/commits/c790ea9af06a8447edac458f2a0cebf27ad85a20
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiff/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/wi/wiff/package.nix

diff --git a/pkgs/by-name/wi/wiff/package.nix b/pkgs/by-name/wi/wiff/package.nix
new file mode 100644
index 000000000000..4866427e228b
--- /dev/null
+++ b/pkgs/by-name/wi/wiff/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  cacert,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wiff";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wez";
+    repo = "wiff";
+    rev = "6e76b0afad17987ef4aafc0c375b69cf83a5f51d";
+    hash = "sha256-PdyixXuob6RoiAUTHO+FJ4GJj6njuZqMTuAwOmsnh4Q=";
+  };
+
+  cargoHash = "sha256-m0gCmZ8ozVjQkuffTaMHmOcaoJAx0aJW5cgKTTi+U6g=";
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  meta = {
+    description = "Terminal-centric diff and code-review utility";
+    longDescription = ''
+      wiff captures a diff and lets you browse and annotate it with syntax
+      highlighting from the comfort of your terminal. Reviews are persisted as
+      local sessions that both a human (through the TUI) and an agent (through
+      the CLI and a skill) can read and write at the same time. It works
+      entirely offline on your local working tree, index or history, and can
+      also mirror a GitHub pull request into a local session and publish the
+      review back to the forge.
+    '';
+    homepage = "https://github.com/wez/wiff";
+    changelog = "https://github.com/wez/wiff/commits/main";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      philocalyst
+    ];
+    mainProgram = "wiff";
+  };
+})
