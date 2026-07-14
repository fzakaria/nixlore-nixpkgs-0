From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sox: use finalAttrs
Date: Tue, 14 Jul 2026 17:30:05 +0000
Message-ID: <541888.patch.50d878deeef7@nixpkgs.nixlore.dev>
In-Reply-To: <541888@nixpkgs.nixlore.dev>
References: <541888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541888/commits/50d878deeef7da3125f8eed14efbffee1a402403
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sox/package.nix b/pkgs/by-name/so/sox/package.nix
index 264599cddbc3..b85d62ad34a2 100644
--- a/pkgs/by-name/so/sox/package.nix
+++ b/pkgs/by-name/so/sox/package.nix
@@ -36,7 +36,7 @@
   libpulseaudio,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sox";
   version = "14.4.2-unstable-2021-05-09";
 
@@ -90,4 +90,4 @@ stdenv.mkDerivation {
     license = if enableAMR then lib.licenses.unfree else lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
-}
+})
