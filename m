From: "Ivan Tarasov" <Ivan.Tarasov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: install Darwin resources into Contents/Resources
Date: Wed, 23 Sep 2026 07:10:44 +0000
Message-ID: <566097.patch.db04b896dba4@nixpkgs.nixlore.dev>
In-Reply-To: <566097@nixpkgs.nixlore.dev>
References: <566097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566097/commits/db04b896dba43edd0cbe14547750255134320c18
X-GitHub-Login: ivant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MacOS version looks up shaders, prefs.config, keys.config, and
tutorial.pdf in Contents/Resources since ahrm/sioyek@178f30a. The
Darwin install used to copy these files next to the binary, so after the
upstream change the window started to open with a blank document.

Assisted-by: grok 1.0.41 (4220f3b224a6) [alpha] / Grok 4.6
---
 pkgs/by-name/si/sioyek/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 7a2ae8c010b5..72648fcbdb3e 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -58,8 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall =
     if stdenv.hostPlatform.isDarwin then
       ''
-        cp -r pdf_viewer/shaders sioyek.app/Contents/MacOS/shaders
-        cp pdf_viewer/{prefs,prefs_user,keys,keys_user}.config tutorial.pdf sioyek.app/Contents/MacOS/
+        mkdir -p sioyek.app/Contents/Resources
+        cp -r pdf_viewer/shaders sioyek.app/Contents/Resources/shaders
+        cp pdf_viewer/{prefs,prefs_user,keys,keys_user}.config tutorial.pdf sioyek.app/Contents/Resources/
 
         mkdir -p $out/Applications $out/bin
         cp -r sioyek.app $out/Applications
