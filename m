From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripwire: init at 0.5.0
Date: Mon, 07 Sep 2026 11:53:39 +0000
Message-ID: <560859.patch.82ad19c77b65@nixpkgs.nixlore.dev>
In-Reply-To: <560859@nixpkgs.nixlore.dev>
References: <560859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560859/commits/82ad19c77b658afb1a4738bcc3694edfec2d9f4a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripwire/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ri/ripwire/package.nix

diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
new file mode 100644
index 000000000000..cde634cd43f9
--- /dev/null
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  tree-sitter,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ripwire";
+  version = "0.5.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "redhat-et";
+    repo = "ripwire";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JB2xwEfDhljHo9tpxmpDkIFvjBdLwkhe7w2KnNrcN+Q=";
+  };
+
+  # Unvendor tree-sitter
+  postPatch = ''
+    rm -r third_party/deps/tree_sitter
+    mkdir -p third_party/deps/tree_sitter
+    ln -s ${tree-sitter.src}/lib third_party/deps/tree_sitter/lib
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    prependToVar cmakeFlags "-DCMAKE_C_COMPILER_AR=$(command -v $AR)"
+    prependToVar cmakeFlags "-DCMAKE_C_COMPILER_RANLIB=$(command -v $RANLIB)"
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  buildInputs = [
+    tree-sitter
+  ];
+
+  hardeningDisable = [ "format" ]; # -Werror=format-security
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The ripgrep of AI context: a zero-dependency C++23 CLI + MCP server giving coding agents a ranked, deterministic map of any repo, blast radius, tests-to-run and quality deltas. Signatures at 80% fewer bytes than bodies; ~5% of a grep-and-read pass's tokens";
+    homepage = "https://github.com/redhat-et/ripwire";
+    changelog = "https://github.com/redhat-et/ripwire/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "ripwire";
+    platforms = lib.platforms.all;
+  };
+})
