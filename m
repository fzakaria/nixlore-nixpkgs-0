From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] desktop-file-utils: enable structuredAttrs, use --replace-fail
Date: Tue, 10 Nov 2026 15:34:07 +0000
Message-ID: <586185.patch.dae2690dd59c@nixpkgs.nixlore.dev>
In-Reply-To: <586185@nixpkgs.nixlore.dev>
References: <586185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586185/commits/dae2690dd59c61a3564f3fbc3ab5d792e1200ea0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desktop-file-utils/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/desktop-file-utils/package.nix b/pkgs/by-name/de/desktop-file-utils/package.nix
index f560160fa609..c1d8f0dcb54a 100644
--- a/pkgs/by-name/de/desktop-file-utils/package.nix
+++ b/pkgs/by-name/de/desktop-file-utils/package.nix
@@ -33,11 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/install.c \
-      --replace \"update-desktop-database\" \"$out/bin/update-desktop-database\"
+      --replace-fail \"update-desktop-database\" \"$out/bin/update-desktop-database\"
   '';
 
   setupHook = ./setup-hook.sh;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.freedesktop.org/wiki/Software/desktop-file-utils";
     description = "Command line utilities for working with .desktop files";
