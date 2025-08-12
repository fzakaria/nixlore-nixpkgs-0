From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tela-circle-icon-theme: refactor
Date: Tue, 12 Aug 2025 14:11:03 +0000
Message-ID: <433107.patch.08e0972a5c7a@nixpkgs.nixlore.dev>
In-Reply-To: <433107@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107/commits/08e0972a5c7a3cd0b8bee9e4362c2d26d5625d0f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tela-circle-icon-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tela-circle-icon-theme/package.nix b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
index 32e86eb997c9..dfa1bddfeebc 100644
--- a/pkgs/by-name/te/tela-circle-icon-theme/package.nix
+++ b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
@@ -34,14 +34,14 @@ lib.checkListOfEnum "tela-circle-icon-theme: color variants"
   colorVariants
 
   stdenvNoCC.mkDerivation
-  rec {
+  (finalAttrs: {
     pname = "tela-circle-icon-theme";
     version = "2025-02-10";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = "tela-circle-icon-theme";
-      tag = version;
+      tag = finalAttrs.version;
       hash = "sha256-5Kqf6QNM+/JGGp2H3Vcl69Vh1iZYPq3HJxhvSH6k+eQ=";
     };
 
@@ -89,4 +89,4 @@ lib.checkListOfEnum "tela-circle-icon-theme: color variants"
       platforms = lib.platforms.linux; # darwin use case-insensitive filesystems that cause hash mismatches
       maintainers = with lib.maintainers; [ romildo ];
     };
-  }
+  })
