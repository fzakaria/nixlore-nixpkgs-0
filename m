From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hushboard: use --replace-fail in postPatch substitutions
Date: Wed, 12 Nov 2025 02:26:13 +0000
Message-ID: <460837.patch.74615ad8d273@nixpkgs.nixlore.dev>
In-Reply-To: <460837@nixpkgs.nixlore.dev>
References: <460837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460837/commits/74615ad8d2739bf730bd4ba0f87bcea1498c93ed
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated hushboard/_pulsectl.py substitution to use --replace-fail
- Updated hushboard.desktop substitution to use --replace-fail
- Ensures build fails if expected strings are not found, improving robustness
---
 pkgs/by-name/hu/hushboard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hu/hushboard/package.nix b/pkgs/by-name/hu/hushboard/package.nix
index 16fadc50b2eb..0dbcae8cdcd1 100644
--- a/pkgs/by-name/hu/hushboard/package.nix
+++ b/pkgs/by-name/hu/hushboard/package.nix
@@ -54,9 +54,9 @@ python3Packages.buildPythonApplication {
 
   postPatch = ''
     substituteInPlace hushboard/_pulsectl.py \
-      --replace "ctypes.util.find_library('libpulse') or 'libpulse.so.0'" "'${libpulseaudio}/lib/libpulse.so.0'"
+      --replace-fail "ctypes.util.find_library('libpulse') or 'libpulse.so.0'" "'${libpulseaudio}/lib/libpulse.so.0'"
     substituteInPlace snap/gui/hushboard.desktop \
-      --replace "\''${SNAP}/hushboard/icons/hushboard.svg" "hushboard"
+      --replace-fail "\''${SNAP}/hushboard/icons/hushboard.svg" "hushboard"
   '';
 
   postInstall = ''
