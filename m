From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigdoc: init at 0.5.1
Date: Wed, 10 Jun 2026 00:25:19 +0000
Message-ID: <530151.patch.321aef519b46@nixpkgs.nixlore.dev>
In-Reply-To: <530151@nixpkgs.nixlore.dev>
References: <530151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530151/commits/321aef519b46b1a4400a5c670a1c026596379ad8
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zigdoc is a CLI tool to view documentation of zig library symbols
including those of the standard library

https://github.com/rockorager/zigdoc
---
 pkgs/by-name/zi/zigdoc/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/zi/zigdoc/package.nix

diff --git a/pkgs/by-name/zi/zigdoc/package.nix b/pkgs/by-name/zi/zigdoc/package.nix
new file mode 100644
index 000000000000..52bb35b5948d
--- /dev/null
+++ b/pkgs/by-name/zi/zigdoc/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig_0_16,
+}:
+
+let
+  zig = zig_0_16;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zigdoc";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "rockorager";
+    repo = "zigdoc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OC84SxB0N+QbyXGAfdHDSWde16IwdCkIPbU699wnvY0=";
+  };
+
+  nativeBuildInputs = [ zig.hook ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/rockorager/zigdoc";
+    description = "CLI tool to view documentation for zig library symbols";
+    changelog = "https://github.com/rockorager/zigdoc/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ddogfoodd ];
+    mainProgram = "zigdoc";
+    inherit (zig.meta) platforms;
+  };
+})
