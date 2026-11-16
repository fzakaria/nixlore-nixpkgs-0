From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] util-linux: only add sqlite if required
Date: Mon, 16 Nov 2026 08:24:38 +0000
Message-ID: <588926.patch.95db106fbd80@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/95db106fbd802700ae0d16f33351858b1ad68c32
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

util-linux only requires sqlite for lastlog.
---
 pkgs/by-name/ut/util-linux/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index c1c5d7b306b0..afb70b7696e6 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -159,6 +159,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     zlib
     libxcrypt
+  ]
+  ++ lib.optionals withLastlog [
     sqlite
   ]
   ++ lib.optionals (cryptsetupSupport == true) [ cryptsetup ]
