From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uzdoom: fix ALSA device support
Date: Sun, 30 Aug 2026 21:22:21 +0000
Message-ID: <558169.patch.90a8eeea3cb7@nixpkgs.nixlore.dev>
In-Reply-To: <558169@nixpkgs.nixlore.dev>
References: <558169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558169/commits/90a8eeea3cb73983a1e34e1c4984ff068ffe0dd0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uz/uzdoom/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index 543fdfbb5ab7..aef97beef463 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  alsa-lib,
   bzip2,
   cmake,
   glib,
@@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
     libx11
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
