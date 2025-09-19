From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdvd: init at 0-unstable-2026-09-19
Date: Fri, 19 Sep 2025 20:51:40 +0000
Message-ID: <444436.patch.c01ef4f2b9d7@nixpkgs.nixlore.dev>
In-Reply-To: <444436@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436/commits/c01ef4f2b9d7fd78fe94dd1ded152580b29102d0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdvd/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/cd/cdvd/package.nix

diff --git a/pkgs/by-name/cd/cdvd/package.nix b/pkgs/by-name/cd/cdvd/package.nix
new file mode 100644
index 000000000000..9d5a34fccaf4
--- /dev/null
+++ b/pkgs/by-name/cd/cdvd/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "cdvd";
+  version = "0-unstable-2026-09-19";
+
+  src = fetchFromGitHub {
+    owner = "Szmelc-INC";
+    repo = "cdvd";
+    rev = "5a6ff849a58e0923a86045bfd90067f8cb7f8d67";
+    hash = "sha256-X3dRhW3/rvHOPD6SYT+7S3zLPC0GjYiru53gJUSq1BY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [ ncurses ];
+
+  installFlags = [ "BINDIR=$(out)/bin" ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Eyecandy screensaver";
+    longDescription = ''
+      A tiny C/ncurses eye candy for the command line.  It draws a
+      bouncing DVD logo with a few extra features.
+    '';
+    homepage = "https://github.com/Szmelc-INC/cdvd";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "cdvd";
+    platforms = lib.platforms.all;
+  };
+}
