From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pince: fix qt wrapping
Date: Sat, 14 Mar 2026 22:56:59 +0000
Message-ID: <499937.patch.8564444da959@nixpkgs.nixlore.dev>
In-Reply-To: <499937@nixpkgs.nixlore.dev>
References: <499937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499937/commits/8564444da959bb174f5411b88dd3c883c92afc06
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook provided by wrapQtAppsHook only apply to ELF files, so the python
script won't be wrapped. Fix by appending qtWrapperArgs to makeWrapperArgs.
---
 pkgs/by-name/pi/pince/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
index 9a757ae3c59d..56b58079f7e1 100644
--- a/pkgs/by-name/pi/pince/package.nix
+++ b/pkgs/by-name/pi/pince/package.nix
@@ -164,6 +164,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   postFixup = ''
+    makeWrapperArgs="$makeWrapperArgs ''${qtWrapperArgs[*]}"
     wrapPythonProgramsIn "$out/lib/pince" "$out ''${pythonPath[*]}"
   '';
 
