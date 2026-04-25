From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexer: init 1.0.7
Date: Sat, 25 Apr 2026 21:06:05 +0000
Message-ID: <513472.patch.cd42b3b3c365@nixpkgs.nixlore.dev>
In-Reply-To: <513472@nixpkgs.nixlore.dev>
References: <513472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513472/commits/cd42b3b3c36593f7627fea5cce151583586ecfe5
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexer/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/he/hexer/package.nix

diff --git a/pkgs/by-name/he/hexer/package.nix b/pkgs/by-name/he/hexer/package.nix
new file mode 100644
index 000000000000..8ced7048097b
--- /dev/null
+++ b/pkgs/by-name/he/hexer/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hexer";
+  version = "1.0.7";
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "hexer";
+    repo = "hexer";
+    tag = "release/${finalAttrs.version}";
+    hash = "sha256-xDgqz2n9urquJHq4N6prh0DYDb3BvH/ijPLgPMbrSLU=";
+  };
+
+  buildInputs = [
+    ncurses
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail "-lcurses" "-lncurses"
+  '';
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "DESTDIR="
+  ];
+
+  meta = {
+    description = "Multi-buffer editor for binary files with a Vi-like interface";
+    longDescription = ''
+      Hexer is a multi-buffer editor for binary files for Unix-like systems
+      that displays its buffer(s) as a hex dump.  The user interface is kept
+      similar to vi/ex.
+    '';
+    homepage = "https://devel.ringlet.net/editors/hexer/";
+    license = [
+      lib.licenses.bsd2
+      lib.licenses.bsd3
+    ];
+    mainProgram = "hexer";
+    maintainers = with lib.maintainers; [ tbutter ];
+    platforms = lib.platforms.linux;
+  };
+})
