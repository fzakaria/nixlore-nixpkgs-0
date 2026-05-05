From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ploticus: fix build by using C17
Date: Tue, 05 May 2026 08:50:44 +0000
Message-ID: <516789.patch.ea585e428527@nixpkgs.nixlore.dev>
In-Reply-To: <516789@nixpkgs.nixlore.dev>
References: <516789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516789/commits/ea585e4285279645e675dcf00d22a636a13a00b8
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/ploticus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pl/ploticus/package.nix b/pkgs/by-name/pl/ploticus/package.nix
index c197e67729dd..498fe40ada0b 100644
--- a/pkgs/by-name/pl/ploticus/package.nix
+++ b/pkgs/by-name/pl/ploticus/package.nix
@@ -40,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-zlib-file-type.patch
   ];
 
+  # GCC 15 uses C23, which fails with the following error
+  # plg.h:283:8: error: conflicting types for 'atof'; have 'double(void)'
+  #   283 | double atof(), sqrt(), log();
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   buildInputs = [
     zlib
     libx11
