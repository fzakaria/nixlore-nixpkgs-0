From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cubicdoom: init at 0-unstable-2020-03-10
Date: Sat, 23 May 2026 10:59:27 +0000
Message-ID: <523311.patch.07b48680035b@nixpkgs.nixlore.dev>
In-Reply-To: <523311@nixpkgs.nixlore.dev>
References: <523311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523311/commits/07b48680035bfa863f10c96721e724df2da3acf1
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubicdoom/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cu/cubicdoom/package.nix

diff --git a/pkgs/by-name/cu/cubicdoom/package.nix b/pkgs/by-name/cu/cubicdoom/package.nix
new file mode 100644
index 000000000000..1669670b3542
--- /dev/null
+++ b/pkgs/by-name/cu/cubicdoom/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  nasm,
+  fetchFromGitHub,
+  makeWrapper,
+  qemu,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cubicdoom";
+  version = "0-unstable-2020-03-10";
+
+  src = fetchFromGitHub {
+    owner = "nanochess";
+    repo = "cubicDoom";
+    rev = "5e88760a968c6f9a9088e515613b24abc0131d46";
+    hash = "sha256-EnkkURcjRTr3mq6EXTr62iMDrat5cl8jqolPb3cAYik=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    nasm
+  ];
+
+  buildInputs = [ qemu ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 doom.img \
+      $out/share/cubicdoom/doom.img
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/cubicdoom \
+      --add-flags "-drive format=raw,file=$out/share/cubicdoom/doom.img,if=floppy,readonly=on"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "512-byte boot sector raycasting game";
+    homepage = "https://github.com/nanochess/cubicDoom";
+    mainProgram = "cubicdoom";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
