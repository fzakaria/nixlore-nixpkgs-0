From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ledit: 2.06 -> 2.08
Date: Mon, 14 Sep 2026 15:00:25 +0000
Message-ID: <563246.patch.67305f1dd0b7@nixpkgs.nixlore.dev>
In-Reply-To: <563246@nixpkgs.nixlore.dev>
References: <563246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563246/commits/67305f1dd0b7883dbe414f7b688c62daefc02fde
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
(cherry picked from commit 404499eebd0898b770e2efb137906acb5d54cd68)
---
 pkgs/by-name/le/ledit/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/le/ledit/package.nix b/pkgs/by-name/le/ledit/package.nix
index 3527dfa1c25e..ee2949e0266c 100644
--- a/pkgs/by-name/le/ledit/package.nix
+++ b/pkgs/by-name/le/ledit/package.nix
@@ -5,15 +5,15 @@
   ocamlPackages,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ledit";
-  version = "2.06";
+  version = "2.08";
 
   src = fetchFromGitHub {
     owner = "chetmurthy";
     repo = "ledit";
-    rev = "3dbd668d9c69aab5ccd61f6b906c14122ae3271d";
-    hash = "sha256-9+isvwOw5Iw5OToztqZ5PiQPj6Pxl2ZqAC7UMF+tCM4=";
+    tag = finalAttrs.version;
+    hash = "sha256-45Y7lzm/KMsSAtnCwYNwIiRPYXNpfMN0UQbkEW9/7aQ=";
   };
 
   preBuild = ''
@@ -51,4 +51,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.delta ];
     mainProgram = "ledit";
   };
-}
+})
