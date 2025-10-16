From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wayland-bongocat: lift make flags out of `preBuild` into `makeFlags`
Date: Thu, 16 Oct 2025 20:43:29 +0000
Message-ID: <452723.patch.71f2c4d01986@nixpkgs.nixlore.dev>
In-Reply-To: <452723@nixpkgs.nixlore.dev>
References: <452723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452723/commits/71f2c4d01986adf1782fb08800bde551b107dd33
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-bongocat/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
index 5574421c87ad..a6135aab6dd2 100644
--- a/pkgs/by-name/wa/wayland-bongocat/package.nix
+++ b/pkgs/by-name/wa/wayland-bongocat/package.nix
@@ -29,13 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-protocols
   ];
 
-  # Build phases
-  # Ensure that the Makefile has the correct directory with the Wayland protocols
-  preBuild = ''
-    export WAYLAND_PROTOCOLS_DIR="${wayland-protocols}/share/wayland-protocols"
-  '';
+  makeFlags = [
+    "WAYLAND_PROTOCOLS_DIR=${wayland-protocols}/share/wayland-protocols"
+    "release"
+  ];
 
-  makeFlags = [ "release" ];
   installPhase = ''
     runHook preInstall
 
