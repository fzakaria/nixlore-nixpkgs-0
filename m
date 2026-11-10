From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libnvidia-container: use correct GOOS/GOARCH env vars
Date: Tue, 10 Nov 2026 17:21:44 +0000
Message-ID: <586267.patch.64322b8a9691@nixpkgs.nixlore.dev>
In-Reply-To: <586267@nixpkgs.nixlore.dev>
References: <586267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586267/commits/64322b8a96913062a561d69d2fa414a3c41e6d2f
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvidia-container/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index 734eeecac985..d7af07574237 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     CGO_ENABLED = "1"; # Needed for cross-compilation
     GOFLAGS = "-trimpath"; # Don't include paths to Go stdlib to resulting binary
-    inherit (go) GOARCH GOOS;
+    inherit (stdenv.hostPlatform.go) GOARCH GOOS;
     NIX_LDFLAGS = toString [
       "-L${lib.getLib libtirpc}/lib"
       "-ltirpc"
