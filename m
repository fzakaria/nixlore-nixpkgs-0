From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fcitx5-qt: use `finalAttrs` and `tag`
Date: Thu, 22 Oct 2026 17:51:00 +0000
Message-ID: <577473.patch.77d35bd25053@nixpkgs.nixlore.dev>
In-Reply-To: <577473@nixpkgs.nixlore.dev>
References: <577473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577473/commits/77d35bd25053cb6758b6f32a5df519a886fcb8b2
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does not change the derivation
---
 pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
index 4d6c8c9c43e1..cf6653ea087b 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
@@ -14,14 +14,14 @@
 let
   majorVersion = lib.versions.major qtbase.version;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-qt${majorVersion}";
   version = "5.1.16";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "fcitx5-qt";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-UJxO+1F9fj6dZKyex680W1fHh+azoQGQAsLPSEQ8dHI=";
   };
 
@@ -61,4 +61,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ poscat ];
     platforms = lib.platforms.linux;
   };
-}
+})
