From: "Even Brenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-utils: wrap all binaries with ALSA_PLUGIN_DIR
Date: Wed, 20 Aug 2025 09:35:01 +0000
Message-ID: <435215.patch.47d3fcdc2dd2@nixpkgs.nixlore.dev>
In-Reply-To: <435215@nixpkgs.nixlore.dev>
References: <435215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435215/commits/47d3fcdc2dd2def58a12a8a79ae6e6a5fc473a8c
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-utils/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
index 343fce8dd957..d9d0c959583e 100644
--- a/pkgs/by-name/al/alsa-utils/package.nix
+++ b/pkgs/by-name/al/alsa-utils/package.nix
@@ -66,7 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
         procps
       ]
     }"
-    wrapProgram $out/bin/aplay --set-default ALSA_PLUGIN_DIR ${plugin-dir}
+    for program in $out/bin/*; do
+        wrapProgram "$program" --set-default ALSA_PLUGIN_DIR "${plugin-dir}"
+    done
   '';
 
   postInstall = ''
