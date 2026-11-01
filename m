From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysprof: fix loongarch64-linux build
Date: Sun, 01 Nov 2026 14:21:33 +0000
Message-ID: <581777.patch.8a3c1ab04b28@nixpkgs.nixlore.dev>
In-Reply-To: <581777@nixpkgs.nixlore.dev>
References: <581777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581777/commits/8a3c1ab04b28ed8af1229e812248b0b9a107e7d0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysprof/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sy/sysprof/package.nix b/pkgs/by-name/sy/sysprof/package.nix
index 6570d84ff486..5b168ef9c324 100644
--- a/pkgs/by-name/sy/sysprof/package.nix
+++ b/pkgs/by-name/sy/sysprof/package.nix
@@ -70,6 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dsystemdunitdir=lib/systemd/system"
     # In a separate libsysprof-capture package
     "-Dinstall-static=false"
+  ]
+  # FAILED: [code=1] src/libsysprof/tests/test-flatpak-info
+  # ld.bfd: src/libsysprof/tests/test-flatpak-info.p/test-flatpak-info.c.o: R_LARCH_ALIGN with offset 2 not aligned to instruction boundary
+  # ld.bfd: BFD (GNU Binutils) 2.46 assertion fail /build/binutils-with-gold-2.46/bfd/elfnn-loongarch.c:4355
+  # ld.bfd: src/libsysprof/tests/test-flatpak-info.p/test-flatpak-info.c.o: relocation R_LARCH_CALL36 right shift 2 error 0xffffffffffffeecb
+  ++ lib.optionals stdenv.hostPlatform.isLoongArch64 [
+    (lib.mesonBool "tests" false)
   ];
 
   passthru = {
