From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treefmt.withConfig: replace `stdenv` with `stdenvNoCC`
Date: Sun, 27 Sep 2026 14:10:01 +0000
Message-ID: <567512.patch.1edf6e8f329e@nixpkgs.nixlore.dev>
In-Reply-To: <567512@nixpkgs.nixlore.dev>
References: <567512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567512/commits/1edf6e8f329ea4345f2e00337352eda92750c949
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treefmt/check-wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt/check-wrapper.nix b/pkgs/by-name/tr/treefmt/check-wrapper.nix
index a7f16e0bdf90..151a99904714 100644
--- a/pkgs/by-name/tr/treefmt/check-wrapper.nix
+++ b/pkgs/by-name/tr/treefmt/check-wrapper.nix
@@ -2,7 +2,7 @@
   lib,
   gitMinimal,
   runCommandLocal,
-  stdenv,
+  stdenvNoCC,
   wrapper,
 }:
 /**
@@ -21,8 +21,8 @@ runCommandLocal "${lib.getName wrapper}-check"
     ];
     inherit project;
     env = {
-      LANG = if stdenv.buildPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
-      LC_ALL = if stdenv.buildPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      LANG = if stdenvNoCC.buildPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      LC_ALL = if stdenvNoCC.buildPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
     };
     meta.description = "Check that the project tree is formatted";
   }
