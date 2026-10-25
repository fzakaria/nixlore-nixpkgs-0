From: "Finn Loske" <finn@finnloske.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blogr-cli: init at 0.5.1
Date: Sun, 25 Oct 2026 23:30:23 +0000
Message-ID: <579017.patch.58e478d94cf1@nixpkgs.nixlore.dev>
In-Reply-To: <579017@nixpkgs.nixlore.dev>
References: <579017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579017/commits/58e478d94cf107e555f8abdb5591e02afed30a6d
X-GitHub-Login: benular
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/bl/blogr-cli/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/bl/blogr-cli/package.nix

diff --git a/pkgs/by-name/bl/blogr-cli/package.nix b/pkgs/by-name/bl/blogr-cli/package.nix
new file mode 100644
index 000000000000..df4a0ef89b6c
--- /dev/null
+++ b/pkgs/by-name/bl/blogr-cli/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "blogr-cli";
+  version = "0.5.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bahdotsh";
+    repo = "blogr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rK1+LkAqti7VfJRKmvDxDtiAHOnnzrDowPDNxF4azDs=";
+  };
+
+  cargoHash = "sha256-qRjObQBrJNXCOSQC6nlrxeRQiWbjQ297accEHgCuRLI=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Write, edit, and publish your blog without ever leaving your terminal";
+    homepage = "https://github.com/bahdotsh/blogr";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "blogr";
+  };
+})
