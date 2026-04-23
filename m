From: "HenrijsS" <henrijs.sprogis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Safeguard icon existance.
Date: Thu, 23 Apr 2026 15:33:10 +0000
Message-ID: <512815.patch.cc116adc1c35@nixpkgs.nixlore.dev>
In-Reply-To: <512815@nixpkgs.nixlore.dev>
References: <512815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512815/commits/cc116adc1c35431138869f5af6bdcfb3419dd123
X-GitHub-Login: HenrijsS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsurf-next/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wi/windsurf-next/package.nix b/pkgs/by-name/wi/windsurf-next/package.nix
index d5eab77f4721..38e89ea1ae76 100644
--- a/pkgs/by-name/wi/windsurf-next/package.nix
+++ b/pkgs/by-name/wi/windsurf-next/package.nix
@@ -58,9 +58,11 @@ in
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
   };
 }).overrideAttrs (oldAttrs: {
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # Windsurf Next uses code-next.png instead of code.png
-    cp $out/lib/windsurf-next/resources/app/resources/linux/code-next.png \
-       $out/lib/windsurf-next/resources/app/resources/linux/code.png
-  '' + oldAttrs.postInstall or "";
+  installPhase = if stdenv.hostPlatform.isLinux then
+    (builtins.replaceStrings
+      [ ''icon_file="$out/lib/windsurf-next/resources/app/resources/linux/code.png"'' ]
+      [ ''icon_file="$out/lib/windsurf-next/resources/app/resources/linux/code-next.png"'' ]
+      oldAttrs.installPhase)
+  else
+    oldAttrs.installPhase;
 })
