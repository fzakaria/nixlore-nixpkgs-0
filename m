From: "djmaxus" <44438314+djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mpm-unwrapped: explicitly turn off unused phases
Date: Thu, 02 Apr 2026 22:25:52 +0000
Message-ID: <506150.patch.009fb06992a8@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150/commits/009fb06992a8837657fcaf7c1148e9d81b197341
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpm-unwrapped/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
index d17cfb55f60e..2f2f2db700f7 100644
--- a/pkgs/by-name/mp/mpm-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpm-unwrapped/package.nix
@@ -21,10 +21,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     };
 
   dontUnpack = true;
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
 
   installPhase = ''
     runHook preInstall
-    install -D "$src" "$out"/bin/mpm
+    install -D "${finalAttrs.src}" "$out"/bin/mpm
     runHook postInstall
   '';
 
