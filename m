From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] makedumpfile: init at 1.7.8
Date: Tue, 07 Oct 2025 16:34:46 +0000
Message-ID: <449565.patch.6d2b8bb8deb8@nixpkgs.nixlore.dev>
In-Reply-To: <449565@nixpkgs.nixlore.dev>
References: <449565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449565/commits/6d2b8bb8deb8019b42b351237665b2c2fda11d0d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ma/makedumpfile/package.nix | 57 ++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ma/makedumpfile/package.nix

diff --git a/pkgs/by-name/ma/makedumpfile/package.nix b/pkgs/by-name/ma/makedumpfile/package.nix
new file mode 100644
index 000000000000..f5fbd33f183f
--- /dev/null
+++ b/pkgs/by-name/ma/makedumpfile/package.nix
@@ -0,0 +1,57 @@
+{
+  bzip2,
+  elfutils,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  zlib,
+  zstd,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "makedumpfile";
+  version = "1.7.8";
+
+  src = fetchFromGitHub {
+    owner = "makedumpfile";
+    repo = "makedumpfile";
+    tag = finalAttrs.version;
+    hash = "sha256-xUYIvNf7Td/PJreuadMTUwy0XaSQVes/9ltrJNiAwVw=";
+  };
+
+  buildInputs = [
+    bzip2
+    zstd
+    elfutils
+    zlib
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace '/usr/share' "/share"
+  '';
+
+  makeFlags = [
+    "USEZSTD=on"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
+    "LINKTYPE=dynamic"
+  ];
+
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "SBINDIR=bin"
+  ];
+
+  postInstall = ''
+    ln -s bin $out/sbin
+  '';
+
+  meta = {
+    homepage = "https://github.com/makedumpfile/makedumpfile";
+    description = "Make Linux crash dump small by filtering and compressing pages";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+    mainProgram = "makedumpfile";
+    platforms = lib.platforms.linux;
+  };
+})
