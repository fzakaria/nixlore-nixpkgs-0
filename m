From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] chickenPackages_5.chickenEggs.glut: unbreak on darwin
Date: Tue, 01 Dec 2026 09:22:06 +0000
Message-ID: <596030.patch.8de85073574c@nixpkgs.nixlore.dev>
In-Reply-To: <596030@nixpkgs.nixlore.dev>
References: <596030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596030/commits/8de85073574cca29c967e6033314d5cd7013ece7
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/compilers/chicken/5/overrides.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 585d2c47084e..8bf9805c1b38 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -154,8 +154,7 @@ in
   glls = addPkgConfig;
   glut =
     old:
-    (brokenOnDarwin old)
-    // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) (
+    lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) (
       addToCscOptions [
         "-I${(lib.getDev pkgs.libglut)}/include"
         "-I${(lib.getDev pkgs.libGL)}/include"
