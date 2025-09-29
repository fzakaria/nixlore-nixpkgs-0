From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] cherry-studio: pin electron_35
Date: Mon, 29 Sep 2025 21:39:51 +0000
Message-ID: <447310.patch.db9dbaada796@nixpkgs.nixlore.dev>
In-Reply-To: <447310@nixpkgs.nixlore.dev>
References: <447310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447310/commits/db9dbaada7967ffc1523b0cccde3c429a2e5a708
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream `package.json` pins the electron release to v35 and it does
not build successfully with newer releases.

(cherry picked from commit 0a243bd7a3495f5b605eb299597eda7f84648abd)
---
 pkgs/by-name/ch/cherry-studio/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index 432aade4a5c5..c380e4bc42f3 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -5,7 +5,7 @@
   yarn-berry_4,
   nodejs,
   python3,
-  electron,
+  electron_35,
   makeWrapper,
   writableTmpDirAsHomeHook,
   makeDesktopItem,
@@ -14,6 +14,7 @@
 }:
 
 let
+  electron = electron_35;
   yarn-berry = yarn-berry_4;
 in
 stdenv.mkDerivation (finalAttrs: {
