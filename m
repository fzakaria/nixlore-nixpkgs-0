From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] harper-desktop: keep installation checks compatible with strict sandboxing
Date: Fri, 16 Oct 2026 21:18:50 +0000
Message-ID: <574988.patch.47d776493069@nixpkgs.nixlore.dev>
In-Reply-To: <574988@nixpkgs.nixlore.dev>
References: <574988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574988/commits/47d776493069a20bd6f33a0d3a339af6b83d7e00
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validate signatures separately because Apple codesign requires host access and rcodesign cannot verify complete bundles.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ha/harper-desktop/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index 960487f82cb5..b592e3074cb3 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -38,11 +38,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # stable macOS Accessibility permissions.
   dontFixup = true;
 
-  # Apple's verifier is required to check the complete signed app bundle.
-  sandboxProfile = ''
-    (allow file-read* process-exec (literal "/usr/bin/codesign"))
-  '';
-
   nativeInstallCheckInputs = [ re-plistbuddy ];
   doInstallCheck = true;
   installCheckPhase = ''
@@ -60,9 +55,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     test -n "$executable"
     test -x "$app/Contents/MacOS/$executable"
 
-    # rcodesign verify only supports individual Mach-O files, not app bundles.
-    /usr/bin/codesign --verify --deep --strict --verbose=2 "$app"
-
     runHook postInstallCheck
   '';
 
