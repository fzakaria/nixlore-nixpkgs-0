From: "Janne Peltola" <git@jannepeltola.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] widelands: add explicit libx11 dependency for Wayland compatibility
Date: Sat, 08 Aug 2026 19:39:28 +0000
Message-ID: <550575.patch.26eaaf936884@nixpkgs.nixlore.dev>
In-Reply-To: <550575@nixpkgs.nixlore.dev>
References: <550575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550575/commits/26eaaf936884a429b2cf7fb3a58ebc15e514e4d1
X-GitHub-Login: jannepeltola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/widelands/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index 9a09fd84a19e..ccc9bc3bb6f1 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -26,6 +26,7 @@
   libsm,
   libice,
   libxext,
+  libx11,
 }:
 
 stdenv.mkDerivation rec {
@@ -79,6 +80,7 @@ stdenv.mkDerivation rec {
     asio
     libsm # XXX: these should be propagated by SDL2?
     libice
+    libx11
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libxext;
 
