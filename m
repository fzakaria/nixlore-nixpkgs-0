From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vlc: do not hardcode `gcc` compiler name
Date: Sun, 28 Jun 2026 22:00:01 +0000
Message-ID: <536460.patch.89e99672a6f5@nixpkgs.nixlore.dev>
In-Reply-To: <536460@nixpkgs.nixlore.dev>
References: <536460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536460/commits/89e99672a6f5883a8ac363f50e7043885a9e376e
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 379e9eb58068..3a793ad7bb20 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -225,7 +225,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     # vlc searches for c11-gcc, c11, c99-gcc, c99, which don't exist and would be wrong for cross compilation anyway.
-    BUILDCC = "${pkgsBuildBuild.stdenv.cc}/bin/gcc";
+    BUILDCC = lib.getExe pkgsBuildBuild.stdenv.cc;
     LIVE555_PREFIX = live555;
   }
   // lib.optionalAttrs stdenv.cc.isGNU {
