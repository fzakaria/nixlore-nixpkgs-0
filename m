From: "Bang Lee" <qusicx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quickemu: add native AAVMF firmware paths
Date: Sat, 18 Jul 2026 21:12:25 +0000
Message-ID: <543321.patch.44ea856fe5e0@nixpkgs.nixlore.dev>
In-Reply-To: <543321@nixpkgs.nixlore.dev>
References: <543321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543321/commits/44ea856fe5e0c68d345dd88efc6b5bd7cfbf0d29
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inject host-built AAVMF firmware into the ARM guest list on aarch64. Cross-architecture guests continue to use the matching firmware bundled with QEMU.

Assisted-by: Pi coding agent (gpt-5.6-sol)
---
 pkgs/by-name/qu/quickemu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index cfd31f3fbeb1..30fa55550573 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -74,6 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
         -e '/OVMF_CODE_4M.secboot.fd/s|ovmfs=(|ovmfs=("${OVMFFull.firmware}","${OVMFFull.variablesMs}" |' \
         -e '/OVMF_CODE_4M.fd/s|ovmfs=(|ovmfs=("${OVMF.firmware}","${OVMF.variables}" |' \
       ''} \
+      ${lib.optionalString stdenv.hostPlatform.isAarch64 ''
+        -e '/AAVMF_CODE.fd/s|ovmfs=(|ovmfs=("${OVMF.firmware}","${OVMF.variables}" |' \
+      ''} \
       -e '/cp "''${VARS_IN}" "''${VARS_OUT}"/a chmod +w "''${VARS_OUT}"' \
       -e 's/Icon=.*qemu.svg/Icon=qemu/' \
       -e 's,\[ -x "\$(command -v smbd)" \],true,' \
