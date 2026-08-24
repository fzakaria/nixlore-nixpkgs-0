From: "Ulises Britos" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] t3code: avoid duplicate desktop utility PATH wrapping
Date: Mon, 24 Aug 2026 02:05:26 +0000
Message-ID: <555921.patch.02484c880931@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921/commits/02484c880931419da1c7d8e9aa908db7c32d77ff
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3code/unwrapped.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 8d7b52c67638..7edd77ed174d 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,7 +1,6 @@
 {
   cctools,
   copyDesktopItems,
-  desktop-file-utils,
   electron_44,
   fetchFromGitHub,
   installShellFiles,
@@ -20,7 +19,6 @@
   stdenv,
   writeDarwinBundle,
   xcbuild,
-  xdg-utils,
   fetchPnpmDeps,
   pnpm_12,
   pnpmConfigHook,
@@ -181,13 +179,7 @@ stdenv.mkDerivation (
 
       makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
         --add-flags "$out"/libexec/t3code/apps/desktop \
-        --inherit-argv0 \
-        ${lib.optionalString stdenv.hostPlatform.isLinux ''--prefix PATH : "${
-          lib.makeBinPath [
-            desktop-file-utils
-            xdg-utils
-          ]
-        }"''}
+        --inherit-argv0
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # node-pty tries to chmod this helper at runtime, but the Nix store is
