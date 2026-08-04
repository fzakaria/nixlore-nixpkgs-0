From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] widelands: add an explicit libX11 dependency
Date: Tue, 04 Aug 2026 00:23:29 +0000
Message-ID: <548978.patch.10d5b0e9c618@nixpkgs.nixlore.dev>
In-Reply-To: <548978@nixpkgs.nixlore.dev>
References: <548978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548978/commits/10d5b0e9c618970477f6aa4109f345a2ed7b5756
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/widelands/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index 9a09fd84a19e..efefdc71694e 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -26,6 +26,7 @@
   libsm,
   libice,
   libxext,
+  libX11,
 }:
 
 stdenv.mkDerivation rec {
@@ -80,7 +81,10 @@ stdenv.mkDerivation rec {
     libsm # XXX: these should be propagated by SDL2?
     libice
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux libxext;
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libxext
+    libX11
+  ];
 
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
