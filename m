From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemesh: init at 0.9.3
Date: Sat, 14 Mar 2026 09:11:58 +0000
Message-ID: <499783.patch.bc36ae69a4d3@nixpkgs.nixlore.dev>
In-Reply-To: <499783@nixpkgs.nixlore.dev>
References: <499783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499783/commits/bc36ae69a4d347328231955d7485885fff2e68e0
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemesh/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/sc/schemesh/package.nix

diff --git a/pkgs/by-name/sc/schemesh/package.nix b/pkgs/by-name/sc/schemesh/package.nix
new file mode 100644
index 000000000000..783033bea528
--- /dev/null
+++ b/pkgs/by-name/sc/schemesh/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  chez,
+  libuuid,
+  lz4,
+  ncurses,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "schemesh";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "cosmos72";
+    repo = "schemesh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OhQpXFg3eroVpw4zkENM4zwqHqGNolstlq9oLhQ2cbY=";
+  };
+
+  buildInputs = [
+    chez
+    libuuid
+    lz4
+    ncurses
+    zlib
+  ];
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = {
+    description = "A Unix shell and Lisp REPL, fused together";
+    homepage = "https://github.com/cosmos72/schemesh";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.sikmir ];
+    platforms = lib.platforms.linux;
+    mainProgram = "schemesh";
+  };
+})
