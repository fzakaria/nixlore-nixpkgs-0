From: "Steven Conaway" <steven.conaway@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] leaf-markdown-viewer: init at 1.28.1
Date: Tue, 01 Sep 2026 04:49:21 +0000
Message-ID: <558669.patch.c57aff0238d1@nixpkgs.nixlore.dev>
In-Reply-To: <558669@nixpkgs.nixlore.dev>
References: <558669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558669/commits/c57aff0238d11d8c2aca11923eca4e280c2506f0
X-GitHub-Login: SConaway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../le/leaf-markdown-viewer/package.nix       | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/le/leaf-markdown-viewer/package.nix

diff --git a/pkgs/by-name/le/leaf-markdown-viewer/package.nix b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
new file mode 100644
index 000000000000..2a5492b5cb6a
--- /dev/null
+++ b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  installShellFiles,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "leaf-markdown-viewer";
+  version = "1.28.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "RivoLink";
+    repo = "leaf";
+    tag = finalAttrs.version;
+    hash = "sha256-xAO52Xhu2QOXzg/TJubTguJ7URddKnQekACnvytx5Qw=";
+  };
+
+  cargoHash = "sha256-Y+sOyHOSEjKW+NEpSjZgqJwXH3IOSFMBGM84oytRNsc=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd leaf $src/completions/leaf.{bash,fish,nu,zsh}
+  '';
+
+  meta = {
+    description = "Terminal Markdown previewer — GUI-like experience";
+    homepage = "https://github.com/RivoLink/leaf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SConaway ];
+  };
+})
