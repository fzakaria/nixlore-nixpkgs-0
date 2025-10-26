From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] cantata: lib.flatten map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:13:10 +0000
Message-ID: <455788.patch.d18a4cf83fc7@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/d18a4cf83fc7e7ae2739d8b7a1052b04c2323683
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cantata/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cantata/package.nix b/pkgs/by-name/ca/cantata/package.nix
index 35482d168b9d..7ca091630c7a 100644
--- a/pkgs/by-name/ca/cantata/package.nix
+++ b/pkgs/by-name/ca/cantata/package.nix
@@ -210,7 +210,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
-  cmakeFlags = lib.flatten (map (e: map (f: fstat e.enable f) e.names) options);
+  cmakeFlags = lib.concatMap (e: map (f: fstat e.enable f) e.names) options;
 
   qtWrapperArgs = lib.optionals (withHttpStream && !withLibVlc) [
     "--prefix GST_PLUGIN_PATH : ${lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gst}"
