From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-utils: fix PATH for alsa-info
Date: Fri, 21 Nov 2025 12:00:30 +0000
Message-ID: <463728.patch.3e57f19d6081@nixpkgs.nixlore.dev>
In-Reply-To: <463728@nixpkgs.nixlore.dev>
References: <463728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463728/commits/3e57f19d6081e13bc6fd4ddc4a5bb6b64a081e4d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script wants to use the 'tree' command and requires 'amixer' to run at all, which
comes from the package itself.
---
 pkgs/by-name/al/alsa-utils/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
index d9d0c959583e..b137ca9c9aee 100644
--- a/pkgs/by-name/al/alsa-utils/package.nix
+++ b/pkgs/by-name/al/alsa-utils/package.nix
@@ -12,6 +12,7 @@
   libsamplerate,
   pciutils,
   procps,
+  tree,
   which,
   fftw,
   pipewire,
@@ -64,8 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
         which
         pciutils
         procps
+        tree
       ]
-    }"
+    }" --prefix PATH : $out/bin
     for program in $out/bin/*; do
         wrapProgram "$program" --set-default ALSA_PLUGIN_DIR "${plugin-dir}"
     done
