From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kora-icon-theme: refactor
Date: Tue, 12 Aug 2025 14:11:01 +0000
Message-ID: <433107.patch.7eafc9a36bb3@nixpkgs.nixlore.dev>
In-Reply-To: <433107@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107/commits/7eafc9a36bb33674335a10addf6d4c0d2dcaa965
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kora-icon-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kora-icon-theme/package.nix b/pkgs/by-name/ko/kora-icon-theme/package.nix
index 61f11515f6f8..5e4d9edc8797 100644
--- a/pkgs/by-name/ko/kora-icon-theme/package.nix
+++ b/pkgs/by-name/ko/kora-icon-theme/package.nix
@@ -9,14 +9,14 @@
   gitUpdater,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kora-icon-theme";
   version = "1.6.5";
 
   src = fetchFromGitHub {
     owner = "bikass";
     repo = "kora";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Oralfx5MzCzkx+c+zwtFp8q83oKrNINd/PmVeugNKGo=";
   };
 
@@ -60,4 +60,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ romildo ];
   };
-}
+})
