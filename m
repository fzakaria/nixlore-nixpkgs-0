From: "Hongbo" <hehongbo@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whdd: init at 3.1
Date: Fri, 19 Sep 2025 09:59:41 +0000
Message-ID: <444288.patch.46f3f602a58e@nixpkgs.nixlore.dev>
In-Reply-To: <444288@nixpkgs.nixlore.dev>
References: <444288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444288/commits/46f3f602a58ed6f7447543d749d4b23cc7085ad4
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hongbo <hehongbo@mail.com>
Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/wh/whdd/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/wh/whdd/package.nix

diff --git a/pkgs/by-name/wh/whdd/package.nix b/pkgs/by-name/wh/whdd/package.nix
new file mode 100644
index 000000000000..29f3dd6d8705
--- /dev/null
+++ b/pkgs/by-name/wh/whdd/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  ncurses,
+  dialog,
+  coreutils,
+  gawk,
+  gnugrep,
+  smartmontools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "whdd";
+  version = "3.1";
+
+  src = fetchFromGitHub {
+    owner = "whdd";
+    repo = "whdd";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-cwaWI3dvjaOgBRlJcxioFb9Xjdv45XmQ71EgCvuArdo=";
+  };
+
+  buildInputs = [
+    dialog
+    ncurses
+  ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  installFlags = [ "DESTDIR=${placeholder "out"}" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/whdd \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          smartmontools
+          gnugrep
+          gawk
+          coreutils
+        ]
+      }
+  '';
+
+  meta = {
+    homepage = "https://whdd.github.io/";
+    description = "HDD diagnostic and data recovery tool for Linux";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "whdd";
+    maintainers = [ lib.maintainers.hehongbo ];
+  };
+})
