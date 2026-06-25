From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebase-memory-mcp: init at 0.8.1
Date: Thu, 25 Jun 2026 15:29:51 +0000
Message-ID: <535308.patch.b6cd65fa3055@nixpkgs.nixlore.dev>
In-Reply-To: <535308@nixpkgs.nixlore.dev>
References: <535308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535308/commits/b6cd65fa3055fb731bc61f74dc68f7f6009814a4
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

High-performance C11 MCP server that indexes codebases into a persistent
knowledge graph (158 languages via vendored tree-sitter, sub-ms structural
queries, single static binary). Built from source via Makefile.cbm.

Homepage: https://github.com/DeusData/codebase-memory-mcp

Assisted-by: OpenCode with glm-5.2
---
 .../co/codebase-memory-mcp/package.nix        | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/co/codebase-memory-mcp/package.nix

diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
new file mode 100644
index 000000000000..c2ed67df3256
--- /dev/null
+++ b/pkgs/by-name/co/codebase-memory-mcp/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gnumake,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "codebase-memory-mcp";
+  version = "0.8.1";
+  src = fetchFromGitHub {
+    owner = "DeusData";
+    repo = "codebase-memory-mcp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-H0l8H2JhPT1Rs0p+CJC1a1qYtnZNgLGe6n7PmM+WvE4=";
+  };
+  nativeBuildInputs = [ gnumake ];
+  buildInputs = [ zlib ];
+  strictDeps = true;
+  __structuredAttrs = true;
+  # scripts/build.sh verifies CC via `file`, which fails on Nix's compiler wrapper.
+  # Call make directly — mirrors upstream flake.nix.
+  buildPhase = ''
+    runHook preBuild
+    make -j$NIX_BUILD_CORES -f Makefile.cbm cbm CFLAGS_EXTRA='-DCBM_VERSION=\"${finalAttrs.version}\"'
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 build/c/codebase-memory-mcp $out/bin/codebase-memory-mcp
+    runHook postInstall
+  '';
+  meta = {
+    homepage = "https://github.com/DeusData/codebase-memory-mcp";
+    description = "High-performance C11 MCP server that indexes codebases into a persistent knowledge graph";
+    mainProgram = "codebase-memory-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gdifolco ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
