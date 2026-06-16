From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termrec: init at 0.19-unstable-2025-09-30
Date: Tue, 16 Jun 2026 15:39:40 +0000
Message-ID: <532356.patch.307b3b7bbc7a@nixpkgs.nixlore.dev>
In-Reply-To: <532356@nixpkgs.nixlore.dev>
References: <532356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532356/commits/307b3b7bbc7a210c5b167c20d0bb62fdbad661e8
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termrec/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/te/termrec/package.nix

diff --git a/pkgs/by-name/te/termrec/package.nix b/pkgs/by-name/te/termrec/package.nix
new file mode 100644
index 000000000000..54a0ce421019
--- /dev/null
+++ b/pkgs/by-name/te/termrec/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  perl,
+  curl,
+  zlib,
+  bzip2,
+  xz,
+  zstd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "termrec";
+  version = "0.19-unstable-2025-09-30";
+
+  src = fetchFromGitHub {
+    owner = "kilobyte";
+    repo = "termrec";
+    rev = "dc3526e87655b5dc1d1174b0e1a3c0f38efa2b99";
+    hash = "sha256-gBomLYUeqnTbYjweOIUKSSxCUuXNGcpTBGwqlc6nqg8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    perl
+  ];
+
+  buildInputs = [
+    curl
+    zlib
+    bzip2
+    xz
+    zstd
+  ];
+
+  meta = {
+    description = "TTY recorder and player";
+    homepage = "https://angband.pl/termrec.html";
+    downloadPage = "https://github.com/kilobyte/termrec";
+    mainProgram = "termrec";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
