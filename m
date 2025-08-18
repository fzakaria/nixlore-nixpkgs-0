From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doxx: init at 0-unstable-2025-08-18
Date: Mon, 18 Aug 2025 02:33:45 +0000
Message-ID: <434616.patch.ed71957d34bf@nixpkgs.nixlore.dev>
In-Reply-To: <434616@nixpkgs.nixlore.dev>
References: <434616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434616/commits/ed71957d34bfa48f6468dbac688236be515dc154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxx/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/do/doxx/package.nix

diff --git a/pkgs/by-name/do/doxx/package.nix b/pkgs/by-name/do/doxx/package.nix
new file mode 100644
index 000000000000..7efbd043db6c
--- /dev/null
+++ b/pkgs/by-name/do/doxx/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "doxx";
+  version = "0-unstable-2025-08-18";
+
+  src = fetchFromGitHub {
+    owner = "bgreenwell";
+    repo = "doxx";
+    rev = "5c957470de1fa937cf96cd847286e2d3ee37cbee";
+    hash = "sha256-ZCvb8FnGdpzEDqYCIFjg+hiO3OZNnZ2+dSDVLx+crTU=";
+  };
+
+  cargoHash = "sha256-1i+IAQc55HYrqJm3Hx0frphSQp7jYGa6i0eOvHVMdCI=";
+
+  postInstall = ''
+    rm $out/bin/generate_test_docs
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI document viewer for `docx` files";
+    longDescription = ''
+      `doxx` is a lightning-fast, terminal-native document viewer for
+      Microsoft Word files. Built with Rust for performance and
+      reliability, it brings Word documents to your command line with
+      beautiful rendering, smart table support, and powerful export
+      capabilities.
+    '';
+    homepage = "https://github.com/bgreenwell/doxx";
+    changelog = "https://github.com/bgreenwell/doxx/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "doxx";
+  };
+})
