From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rsync: skip hardlinks-emlink-recovery test when cross-compiling
Date: Wed, 11 Nov 2026 07:37:03 +0000
Message-ID: <586590.patch.bba6fe6d0314@nixpkgs.nixlore.dev>
In-Reply-To: <586590@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590/commits/bba6fe6d0314baf761e57cae1b955f8bc3ae9bb8
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsync/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index b56318c1510b..ff3daf148d79 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -146,6 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
         ++ lib.optional stdenv.hostPlatform.isMusl "misc-coverage"
         # These require a native compiler and dynamic interposition.
         ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+          "hardlinks-emlink-recovery"
           "link-dest-symlink-enotsup"
           "partial-protected-regular-retry-linux"
         ]
