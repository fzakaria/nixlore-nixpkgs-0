From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] EXODUS: init at unstable-2025-03-31
Date: Sat, 03 Jan 2026 23:03:42 +0000
Message-ID: <476733.patch.62fe2a152e27@nixpkgs.nixlore.dev>
In-Reply-To: <476733@nixpkgs.nixlore.dev>
References: <476733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476733/commits/62fe2a152e2761ae5ede40fee70260b46adc1bdd
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/EXODUS/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ex/EXODUS/package.nix

diff --git a/pkgs/by-name/ex/EXODUS/package.nix b/pkgs/by-name/ex/EXODUS/package.nix
new file mode 100644
index 000000000000..0b4cc95ab8c3
--- /dev/null
+++ b/pkgs/by-name/ex/EXODUS/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  SDL2,
+  makeWrapper,
+}:
+stdenv.mkDerivation {
+  pname = "exodus";
+  version = "unstable-2025-03-31";
+  src = fetchFromGitHub {
+    owner = "nrootconauto";
+    repo = "EXODUS";
+    rev = "6d806dd5ae5507858c03c4d13be1f3d37a06fa4b";
+    hash = "sha256-EmIoJj5IjLy0dvuBQR46Oi/xgkbqv/IT+cJa59/aaWI=";
+  };
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
+  buildInputs = [ SDL2 ];
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp -a ../exodus $out/bin
+    runHook postInstall
+  '';
+  # tell the EXODUS program where the TempleOS root and bootstrap is
+  postFixup = ''
+    wrapProgram $out/bin/exodus \
+      --add-flags "--root=$src/T --hcrtfile=$src/HCRT_BOOTSTRAP.BIN"
+  '';
+  meta = with lib; {
+    description = "EXODUS - A TempleOS emulator";
+    homepage = "https://github.com/nrootconauto/EXODUS";
+    license = licenses.zlib;
+    maintainers = with maintainers; [ matthewcroughan ];
+    platforms = platforms.unix;
+  };
+}
