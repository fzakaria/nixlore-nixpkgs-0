From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tetranglix: init at 1.0
Date: Sat, 23 May 2026 10:30:35 +0000
Message-ID: <523303.patch.9ade94f0f1d9@nixpkgs.nixlore.dev>
In-Reply-To: <523303@nixpkgs.nixlore.dev>
References: <523303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523303/commits/9ade94f0f1d9b9d43802f8dcb1dce4473d54e778
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetranglix/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/te/tetranglix/package.nix

diff --git a/pkgs/by-name/te/tetranglix/package.nix b/pkgs/by-name/te/tetranglix/package.nix
new file mode 100644
index 000000000000..1d96cf6161cc
--- /dev/null
+++ b/pkgs/by-name/te/tetranglix/package.nix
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
+  pname = "tetranglix";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "nanochess";
+    repo = "tetranglix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eQ5whKYcTcFumbeqR54pnrWSweEXGswE+2NQ7Y+IR7w=";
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
+    install -Dm644 tetranglix.img \
+      $out/share/tetranglix/tetranglix.img
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/tetranglix \
+      --add-flags "-drive format=raw,file=$out/share/tetranglix/tetranglix.img,if=floppy,readonly=on"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Bootable 512-byte Tetris clone";
+    homepage = "https://github.com/nanochess/tetranglix";
+    mainProgram = "tetranglix";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
