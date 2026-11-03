From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tzdata: disable tests for now"
Date: Tue, 03 Nov 2026 23:00:29 +0000
Message-ID: <582873.patch.3d0c8dc4c44d@nixpkgs.nixlore.dev>
In-Reply-To: <582873@nixpkgs.nixlore.dev>
References: <582873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582873/commits/3d0c8dc4c44d06a43b261860231faec6a19f865f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit df0228273ddafe1ce69543596984f61cf002cf00 because
another fix has been merged in e3e93a80b81f03e0ef4092a9b1b5051fdf970286.
---
 pkgs/by-name/tz/tzdata/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 080911c2e33b..14898da9f829 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doCheck = false; # https://lists.iana.org/hyperkitty/list/tz@iana.org/thread/CBEK3HXYBOXGD34ZFDSF64QIDT7ZWGBB/
+  doCheck = true;
   checkTarget = "check";
 
   installFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
