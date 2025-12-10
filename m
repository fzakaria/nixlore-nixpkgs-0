From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsnav: init at 0.1
Date: Wed, 10 Dec 2025 18:05:37 +0000
Message-ID: <469669.patch.d1d9bb82f943@nixpkgs.nixlore.dev>
In-Reply-To: <469669@nixpkgs.nixlore.dev>
References: <469669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469669/commits/d1d9bb82f943470afe95d05d6dc7f5bedcc447ef
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsnav/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/fs/fsnav/package.nix

diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
new file mode 100644
index 000000000000..feef5f9b4a6e
--- /dev/null
+++ b/pkgs/by-name/fs/fsnav/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  freetype,
+  libpng,
+  libjpeg,
+  libGL,
+  libGLU,
+  freeglut,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fsnav";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "jtsiomb";
+    repo = "fsnav";
+    tag = "v${version}";
+    hash = "sha256-Bt1QRqtJkVFR1uMzmB3OUyqyzUyJdQyQdbMOfMyWJOc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    freetype
+    libpng
+    libjpeg
+    libGL
+    libGLU
+    freeglut
+  ];
+
+  preBuild = ''
+    makeFlagsArray+=(
+      "PREFIX=$out"
+      "CC=$CC"
+      "CXX=$CXX"
+    )
+  '';
+
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/fsnav
+  '';
+
+  meta = {
+    description = "3D filesystem navigator inspired by SGI FSN";
+    homepage = "https://github.com/jtsiomb/fsnav";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ aaravrav ];
+    mainProgram = "fsnav";
+    platforms = with lib.platforms; linux;
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  };
+
+}
