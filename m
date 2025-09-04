From: "kqr" <a@xkqr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ee: init at 1.5.2
Date: Thu, 04 Sep 2025 04:07:02 +0000
Message-ID: <440047.patch.d3410cf27e89@nixpkgs.nixlore.dev>
In-Reply-To: <440047@nixpkgs.nixlore.dev>
References: <440047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440047/commits/d3410cf27e8970ef21e63a7a72985f4195333101
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: isabel, ungeskriptet, qweered
---
 pkgs/by-name/ee/ee/package.nix | 52 ++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ee/ee/package.nix

diff --git a/pkgs/by-name/ee/ee/package.nix b/pkgs/by-name/ee/ee/package.nix
new file mode 100644
index 000000000000..8be454f4b069
--- /dev/null
+++ b/pkgs/by-name/ee/ee/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  nix-update-script,
+  fetchgit,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ee";
+  version = "1.5.2";
+
+  src = fetchgit {
+    url = "https://git.freebsd.org/src.git";
+    tag = "release/14.3.0";
+    outputHash = "sha256-nMhHXeoam9VtUuhhi0eoGZfcW9zZhpYQKVYbkAbfgc0=";
+    rootDir = "contrib/ee";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  buildInputs = [ ncurses ];
+
+  postPatch = ''
+    substituteInPlace create.make --replace-fail "/usr/include/curses.h" "${ncurses.dev}/include/ncurses.h"
+    substituteInPlace create.make --replace-fail "-lcurses" "-lncurses"
+  '';
+
+  NIX_CFLAGS_COMPILE = "-DHAS_UNISTD=1 -DHAS_STDLIB=1 -DHAS_SYS_WAIT=1";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp ee $out/bin/ee
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "classic curses text editor";
+    homepage = "https://man.freebsd.org/cgi/man.cgi?ee";
+    longDescription = ''
+      An easy to use text editor. Intended to be usable with little or no
+      instruction. Provides a terminal (curses based) interface. Features
+      pop-up menus. Born in HP-UX, included in FreeBSD.
+    '';
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    mainProgram = "ee";
+  };
+})
