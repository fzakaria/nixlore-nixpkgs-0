From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootrogue: init at 0-unstable-2020-03-10
Date: Sat, 23 May 2026 10:46:25 +0000
Message-ID: <523307.patch.9d56c02c8f61@nixpkgs.nixlore.dev>
In-Reply-To: <523307@nixpkgs.nixlore.dev>
References: <523307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523307/commits/9d56c02c8f61ce3d51617f99a8aaab3c80dd9a41
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootrogue/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootrogue/package.nix

diff --git a/pkgs/by-name/bo/bootrogue/package.nix b/pkgs/by-name/bo/bootrogue/package.nix
new file mode 100644
index 000000000000..ca84bbc3f326
--- /dev/null
+++ b/pkgs/by-name/bo/bootrogue/package.nix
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
+  pname = "bootrogue";
+  version = "0-unstable-2020-03-10";
+
+  src = fetchFromGitHub {
+    owner = "nanochess";
+    repo = "bootRogue";
+    rev = "118e1cb7818fdd152b4f008548408ed0ed45e06f";
+    hash = "sha256-Nydj9gCkv5Tu3GQ6RdwoIDKb8xZF3UPudkkItNY694A=";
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
+    install -Dm644 rogue.img \
+      $out/share/bootrogue/rogue.img
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/bootrogue \
+      --add-flags "-drive format=raw,file=$out/share/bootrogue/rogue.img,if=floppy,readonly=on"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "510-byte boot sector roguelike game";
+    homepage = "https://github.com/nanochess/bootRogue";
+    mainProgram = "bootrogue";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
