From: "Bouraoui Ochi" <bouraoui@outlook.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zetui: init at 0.1.0
Date: Wed, 27 May 2026 03:15:52 +0000
Message-ID: <524673.patch.0e9586eb5ec8@nixpkgs.nixlore.dev>
In-Reply-To: <524673@nixpkgs.nixlore.dev>
References: <524673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524673/commits/0e9586eb5ec8f3a23c4b90d76191ec45544752ea
X-GitHub-Login: zexk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zetui/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ze/zetui/package.nix

diff --git a/pkgs/by-name/ze/zetui/package.nix b/pkgs/by-name/ze/zetui/package.nix
new file mode 100644
index 000000000000..ae2df3765bc3
--- /dev/null
+++ b/pkgs/by-name/ze/zetui/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig_0_14,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zetui";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "zexk";
+    repo = "zetui";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-D5vpMUZAhIUMO3xvm3mlqy4Ky0VzTxeVX85y+w7vzpY=";
+  };
+
+  nativeBuildInputs = [ zig_0_14.hook ];
+
+  meta = {
+    description = "ANSI/C89 single-header TUI library with first-class Zig bindings";
+    homepage = "https://github.com/zexk/zetui";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ zexk ];
+    platforms = lib.platforms.unix;
+  };
+})
