From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chez-racket: fix eval on unsupported systems
Date: Sat, 18 Jul 2026 19:42:41 +0000
Message-ID: <543306.patch.d452df076006@nixpkgs.nixlore.dev>
In-Reply-To: <543306@nixpkgs.nixlore.dev>
References: <543306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543306/commits/d452df076006a1a690a05d54b54c6af790a23204
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93d36b4ae1af4659c17f80ab5871aae935b85a9d)
---
 pkgs/by-name/ch/chez-racket/package.nix | 2 +-
 pkgs/by-name/ch/chez-racket/shared.nix  | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chez-racket/package.nix b/pkgs/by-name/ch/chez-racket/package.nix
index 37a0dd0cce7c..240b72ba14a5 100644
--- a/pkgs/by-name/ch/chez-racket/package.nix
+++ b/pkgs/by-name/ch/chez-racket/package.nix
@@ -15,7 +15,7 @@ let
     else if stdenv.hostPlatform.isPower then
       "ppc${toString stdenv.hostPlatform.parsed.cpu.bits}"
     else
-      throw "Add ${stdenv.hostPlatform.parsed.cpu.arch} to chezArch to enable building chez-racket";
+      throw "Add ${stdenv.hostPlatform.parsed.cpu.name} to chezArch to enable building chez-racket";
 
   chezOs =
     if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/ch/chez-racket/shared.nix b/pkgs/by-name/ch/chez-racket/shared.nix
index aa38643ee4f4..fc7b9f2f9051 100644
--- a/pkgs/by-name/ch/chez-racket/shared.nix
+++ b/pkgs/by-name/ch/chez-racket/shared.nix
@@ -56,7 +56,9 @@ stdenv.mkDerivation (
       homepage = "https://github.com/racket/ChezScheme";
       license = lib.licenses.asl20;
       maintainers = [ ];
-      platforms = lib.platforms.unix;
+      platforms = lib.intersectLists lib.platforms.unix (
+        lib.platforms.x86 ++ lib.platforms.aarch64 ++ lib.platforms.arm ++ lib.platforms.power
+      );
     };
   }
 )
