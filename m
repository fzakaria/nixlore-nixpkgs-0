From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] zotero: Fix aarch64-linux build
Date: Fri, 23 Jan 2026 15:16:47 +0000
Message-ID: <483099.patch.3d3503f47aed@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/3d3503f47aed8dd5583bb700b01346051fc3e957
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires "arm64" instead of "aarch64".
---
 pkgs/by-name/zo/zotero/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 48aac7ce667d..246e5fbadeaf 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -221,7 +221,9 @@ buildNpmPackage rec {
     if ${lib.boolToString stdenv.targetPlatform.isDarwin}; then
       cp -r '${firefox-esr-140-unwrapped}/Applications/Firefox ESR.app' app/xulrunner/Firefox.app
     else
-      cp -r '${firefox-esr-140-unwrapped}/lib/firefox' app/xulrunner/firefox-${stdenv.targetPlatform.parsed.kernel.name}-${stdenv.targetPlatform.parsed.cpu.name}
+      cp -r '${firefox-esr-140-unwrapped}/lib/firefox' app/xulrunner/firefox-${stdenv.targetPlatform.parsed.kernel.name}-${
+        lib.replaceString "aarch64" "arm64" stdenv.targetPlatform.parsed.cpu.name
+      }
     fi
     chmod -R u+w app/xulrunner/
 
