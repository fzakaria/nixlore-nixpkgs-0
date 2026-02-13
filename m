From: "Hadi Chokr" <hadichokr@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] myman: init at 0.7.0
Date: Fri, 13 Feb 2026 09:35:23 +0000
Message-ID: <490057.patch.0b8ac84783e6@nixpkgs.nixlore.dev>
In-Reply-To: <490057@nixpkgs.nixlore.dev>
References: <490057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490057/commits/0b8ac84783e6f932f42ff6177ffdb9162746304a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hadi Chokr <hadichokr@icloud.com>

Co-authored-by: Jo <jopejoe1@missing.ninja>
---
 pkgs/by-name/my/myman/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/my/myman/package.nix

diff --git a/pkgs/by-name/my/myman/package.nix b/pkgs/by-name/my/myman/package.nix
new file mode 100644
index 000000000000..97f39fce714d
--- /dev/null
+++ b/pkgs/by-name/my/myman/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "myman";
+  version = "0.7.0";
+
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/myman/files/myman/myman-${finalAttrs.version}/myman-${finalAttrs.version}.tar.gz";
+    hash = "sha512-elJo+pqSdcjUa1fPcU6InCIVgaXL4Zs4jmpgI2Z/mUH3ZK9r5H+/HxGkMPFJ+/anoLtb4t2SsWwHAg+d6PyYtg==";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
+  buildInputs = [ ncurses ];
+
+  configureFlags = [
+    "--with-xterm"
+    "--with-rxvt"
+    "--with-kterm"
+    "--with-ncurses"
+  ];
+
+  meta = {
+    description = "Pacman clone with an ncurses and a 'graphic' interface";
+    homepage = "http://myman.sourceforge.net/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ silverhadch ];
+    platforms = lib.platforms.unix;
+    mainProgram = "myman";
+  };
+})
