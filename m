From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] libsForQt5.ldutils: use qt5 libraries directly
Date: Fri, 05 Jun 2026 02:05:48 +0000
Message-ID: <528188.patch.bf0acd291e77@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/bf0acd291e772545bcb0c6bb4daa6fd4fd2b69f7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ldutils/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ldutils/default.nix b/pkgs/development/libraries/ldutils/default.nix
index 3a19c4902ecd..b0eedff04012 100644
--- a/pkgs/development/libraries/ldutils/default.nix
+++ b/pkgs/development/libraries/ldutils/default.nix
@@ -2,7 +2,8 @@
   mkDerivation,
   lib,
   fetchFromGitLab,
-  libsForQt5,
+  qtcharts,
+  qtsvg,
   cmake,
 }:
 mkDerivation {
@@ -17,7 +18,7 @@ mkDerivation {
     hash = "sha256-UMDayvz9RlcR4HVJNn7tN4FKbiKAFRSPaK0osA6OGTI=";
   };
 
-  buildInputs = with libsForQt5.qt5; [
+  buildInputs = [
     qtcharts
     qtsvg
   ];
