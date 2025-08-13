From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] libva: depend on libxcb independently of libx11 propagating it
Date: Wed, 13 Aug 2025 15:07:53 +0000
Message-ID: <433420.patch.c9e60222c1c8@nixpkgs.nixlore.dev>
In-Reply-To: <433420@nixpkgs.nixlore.dev>
References: <433420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433420/commits/c9e60222c1c8136f8f09085b760529f96b169273
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libva/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index a52191590f3f..38782260ed0a 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -9,6 +9,7 @@
   libdrm,
   minimal ? false,
   libX11,
+  libxcb,
   libXext,
   libXfixes,
   wayland,
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!minimal) [
     libX11
+    libxcb
     libXext
     libXfixes
     wayland
