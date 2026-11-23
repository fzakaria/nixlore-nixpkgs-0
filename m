From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rsync: skip hardlinks-emlink-recovery test when cross-compiling
Date: Mon, 23 Nov 2026 18:46:39 +0000
Message-ID: <592212.patch.9a44cd933ebd@nixpkgs.nixlore.dev>
In-Reply-To: <592212@nixpkgs.nixlore.dev>
References: <592212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592212/commits/9a44cd933ebdc14eb71d58459868732d906c5ca4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bba6fe6d0314baf761e57cae1b955f8bc3ae9bb8)
---
 pkgs/by-name/rs/rsync/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 51f3cdcc8cd6..669f3c18d913 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -148,6 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
         ++ lib.optional stdenv.hostPlatform.isMusl "misc-coverage"
         # These require a native compiler and dynamic interposition.
         ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+          "hardlinks-emlink-recovery"
           "link-dest-symlink-enotsup"
           "partial-protected-regular-retry-linux"
         ]
