From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap: Fix cross compilation
Date: Tue, 10 Nov 2026 15:43:26 +0000
Message-ID: <586194.patch.3261f6329252@nixpkgs.nixlore.dev>
In-Reply-To: <586194@nixpkgs.nixlore.dev>
References: <586194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586194/commits/3261f632925249d6488d74905c4ec4e33ec5165b
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GOARCH and GOOS are now set from `stdenv.hostPlatform.go`
---
 pkgs/by-name/li/libcap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index b47bcd1ce674..910617b8e574 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -67,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     "GOLANG=yes"
     "GOCACHE=\${TMPDIR}/go-cache"
     "GOFLAGS=-trimpath"
-    "GOARCH=${pkgsBuildHost.go.GOARCH}"
-    "GOOS=${pkgsBuildHost.go.GOOS}"
+    "GOARCH=${stdenv.hostPlatform.go.GOARCH}"
+    "GOOS=${stdenv.hostPlatform.go.GOOS}"
   ]
   ++ lib.optionals isStatic [
     "SHARED=no"
