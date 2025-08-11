From: "Oleksandr Knyshuk" <olk@disr.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protobuf-language-server: init at 0.1.1-unstable-2025-05-21
Date: Mon, 11 Aug 2025 14:19:30 +0000
Message-ID: <432820.patch.4a1fe19a1398@nixpkgs.nixlore.dev>
In-Reply-To: <432820@nixpkgs.nixlore.dev>
References: <432820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432820/commits/4a1fe19a13985ef4921866cf640844955f09f9b0
X-GitHub-Login: oknyshuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An LSP implementation for Google Protocol Buffers
https://github.com/lasorda/protobuf-language-server
---
 .../pr/protobuf-language-server/package.nix   | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pr/protobuf-language-server/package.nix

diff --git a/pkgs/by-name/pr/protobuf-language-server/package.nix b/pkgs/by-name/pr/protobuf-language-server/package.nix
new file mode 100644
index 000000000000..c27850b557f4
--- /dev/null
+++ b/pkgs/by-name/pr/protobuf-language-server/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "protobuf-language-server";
+  version = "0.1.1-unstable-2025-05-21";
+
+  src = fetchFromGitHub {
+    owner = "lasorda";
+    repo = "protobuf-language-server";
+    rev = "ecab27467944346fb4227f90161d3ec823346646";
+    hash = "sha256-hN91/yBcybF/4syItD1B03/qlR4cICYJQ3NNjIDBOrs=";
+  };
+
+  vendorHash = "sha256-4nTpKBe7ekJsfQf+P6edT/9Vp2SBYbKz1ITawD3bhkI=";
+
+  # Exclude the example binary from being built
+  excludedPackages = [ "./go-lsp/example" ];
+
+  postPatch = ''
+    # Fix the generate function in methods_gen_test.go to include proper imports
+    substituteInPlace go-lsp/lsp/methods_gen_test.go \
+      --replace-fail 'pkg := "// code gen by methods_gen_test.go, do not edit!\npackage lsp\n"' \
+      'pkg := "// code gen by methods_gen_test.go, do not edit!\npackage lsp\n\nimport (\n\t\"context\"\n\n\t\"github.com/lasorda/protobuf-language-server/go-lsp/jsonrpc\"\n\t\"github.com/lasorda/protobuf-language-server/go-lsp/lsp/defines\"\n)\n"'
+  '';
+
+  meta = {
+    description = "Language server implementation for Google Protocol Buffers";
+    homepage = "https://github.com/lasorda/protobuf-language-server";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ olk ];
+    platforms = lib.platforms.all;
+  };
+})
