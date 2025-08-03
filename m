From: "bizmythy" <andrew.p.council@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protobuf-language-server: init at 0.1.1
Date: Sun, 03 Aug 2025 20:17:35 +0000
Message-ID: <430739.patch.c9c9027c71e0@nixpkgs.nixlore.dev>
In-Reply-To: <430739@nixpkgs.nixlore.dev>
References: <430739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430739/commits/c9c9027c71e02013b199fbbd63438077796a56d0
X-GitHub-Login: drew-council
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skip TestMethodsGen which breaks other tests

formatting

Applied suggested changes from acid-bong, using modern nixpkgs best practices
---
 .../pr/protobuf-language-server/package.nix   | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/pr/protobuf-language-server/package.nix

diff --git a/pkgs/by-name/pr/protobuf-language-server/package.nix b/pkgs/by-name/pr/protobuf-language-server/package.nix
new file mode 100644
index 000000000000..095e0c0fc021
--- /dev/null
+++ b/pkgs/by-name/pr/protobuf-language-server/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "protobuf-language-server";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "lasorda";
+    repo = "protobuf-language-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bDsvByXa2kH3DnvQpAq79XvwFg4gfhtOP2BpqA1LCI0=";
+  };
+
+  vendorHash = "sha256-dRria1zm5Jk7ScXh0HXeU686EmZcRrz5ZgnF0ca9aUQ=";
+
+  # TestMethodsGen overwrites go-lsp/lsp/methods_gen.go with missing imports.
+  # This causes other tests to break.
+  checkFlags = [ "-skip=TestMethodsGen" ];
+
+  meta = {
+    description = "Language server implementation for Google Protocol Buffers";
+    mainProgram = "protobuf-language-server";
+    homepage = "https://github.com/lasorda/protobuf-language-server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bizmyth ];
+  };
+})
