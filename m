From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] shairport-sync: backport AirPort 1 fallback fix
Date: Tue, 29 Sep 2026 03:02:44 +0000
Message-ID: <568092.patch.e7d968b79767@nixpkgs.nixlore.dev>
In-Reply-To: <568092@nixpkgs.nixlore.dev>
References: <568092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568092/commits/e7d968b79767c7ce44bc15d86d3aebb2ecf589e8
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21b59bc099929dc0dcf3f55cb7def5817999654e)
---
 pkgs/by-name/sh/shairport-sync/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 39b3272381b9..9dfc5343838a 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   pkg-config,
   openssl,
@@ -66,6 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mSPuvUzfvm/kZS0LDJhve7SAB35jSH7hhOcOxPXuLww=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "decode-classic-l16-uncompressed-pcm-in-ffmpeg-builds.patch";
+      url = "https://github.com/mikebrady/shairport-sync/commit/be30b6b2cc08fb679bbe9a1bff3f76068736952d.patch";
+      hash = "sha256-1mLRp4tH7DZQ3HFDXI7Rm99g2jJp+aIkY1tsov9Yi38=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
