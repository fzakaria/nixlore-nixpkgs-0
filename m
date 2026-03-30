From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gst-thumbnailers: add update script
Date: Mon, 30 Mar 2026 22:37:22 +0000
Message-ID: <505128.patch.dff7ff2b9916@nixpkgs.nixlore.dev>
In-Reply-To: <505128@nixpkgs.nixlore.dev>
References: <505128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505128/commits/dff7ff2b9916d71ce187da193e38419cfe6e9aaa
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gst-thumbnailers/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gs/gst-thumbnailers/package.nix b/pkgs/by-name/gs/gst-thumbnailers/package.nix
index 618a06b4b513..266193a811be 100644
--- a/pkgs/by-name/gs/gst-thumbnailers/package.nix
+++ b/pkgs/by-name/gs/gst-thumbnailers/package.nix
@@ -14,6 +14,7 @@
   libglycin,
   glycin-loaders,
   callPackage,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.thumbnailers = callPackage ./tests.nix { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
