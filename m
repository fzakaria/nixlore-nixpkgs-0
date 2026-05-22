From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lights: init at 0-unstable-2020-03-10
Date: Fri, 22 May 2026 12:11:38 +0000
Message-ID: <522996.patch.323ddaf9d63f@nixpkgs.nixlore.dev>
In-Reply-To: <522996@nixpkgs.nixlore.dev>
References: <522996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522996/commits/323ddaf9d63f6dcae576be1212701cf2ce2ac27a
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lights/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/li/lights/package.nix

diff --git a/pkgs/by-name/li/lights/package.nix b/pkgs/by-name/li/lights/package.nix
new file mode 100644
index 000000000000..5219718b280a
--- /dev/null
+++ b/pkgs/by-name/li/lights/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nasm,
+  qemu,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lights";
+  version = "0-unstable-2020-03-10";
+
+  src = fetchFromGitHub {
+    owner = "nanochess";
+    repo = "lights";
+    rev = "4f92b327c1531f997fc41ca949bc6e3905b08dfd";
+    hash = "sha256-/KwrTsvf8dssh2isqMCu7KJG+STUxR3+ErumxWTOJL4=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    nasm
+    makeWrapper
+  ];
+
+  buildInputs = [ qemu ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 lights.img \
+      $out/share/lights/lights.img
+
+    makeWrapper ${qemu}/bin/qemu-system-i386 \
+      $out/bin/lights \
+      --add-flags "-drive format=raw,file=$out/share/lights/lights.img,if=floppy,readonly=on"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "510-byte boot sector sequence memory game";
+    homepage = "https://github.com/nanochess/lights";
+    mainProgram = "lights";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+
+  };
+})
