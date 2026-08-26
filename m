From: "mmc" <96266047+mmclinton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spectral-mic: suffix xdg-utils onto PATH instead of prefixing
Date: Wed, 26 Aug 2026 19:36:35 +0000
Message-ID: <556816.patch.a44ee47c4246@nixpkgs.nixlore.dev>
In-Reply-To: <556816@nixpkgs.nixlore.dev>
References: <556816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556816/commits/a44ee47c424607a161fc9f9307948835fe57d618
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/sp/spectral-mic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
index 53ae49bab9aa..a5dd740483e4 100644
--- a/pkgs/by-name/sp/spectral-mic/package.nix
+++ b/pkgs/by-name/sp/spectral-mic/package.nix
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # xdg-utils would otherwise fail the spawn silently.
     wrapProgram $out/bin/spectral \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath dlopenLibs}" \
-      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
+      --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
