From: "conao3" <conao3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: restore wrapper flags dropped by #596428
Date: Mon, 07 Dec 2026 20:57:33 +0000
Message-ID: <598925.patch.95c964470452@nixpkgs.nixlore.dev>
In-Reply-To: <598925@nixpkgs.nixlore.dev>
References: <598925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598925/commits/95c964470452b5809d9a33937222a804af688816
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 6199c76f81d2 ("discord: Fix updater patch to align with the new updater") accidentally removed `--run '[ -t 1 ] || exec > /dev/null 2>&1'` and `--add-flags ${lib.escapeShellArg commandLineArgs}` from `wrapProgramShell` in `pkgs/by-name/di/discord/linux.nix`, leaving a trailing backslash on `--suffix VK_ADD_DRIVER_FILES`.

Restore both lines so `commandLineArgs` overrides work again and non-TTY launches redirect stdout and stderr as before.

Assisted-by: Antigravity:gemini-4-neon
---
 pkgs/by-name/di/discord/linux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index b0185ec2fd77..d4489326f66f 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -246,6 +246,8 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix LD_LIBRARY_PATH : $out/opt/${binaryName}:${addDriverRunpath.driverLink}/lib \
         ${lib.strings.optionalString (!useFHSEnv) "--prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}"} \
         --suffix VK_ADD_DRIVER_FILES : "${addDriverRunpath.driverLink}/share/vulkan/icd.d" \
+        --run '[ -t 1 ] || exec > /dev/null 2>&1' \
+        --add-flags ${lib.escapeShellArg commandLineArgs}
 
     ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
     # Without || true the install would fail on case-insensitive filesystems
