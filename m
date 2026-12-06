From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meowlnir: use finalAttrs
Date: Sun, 06 Dec 2026 15:20:47 +0000
Message-ID: <598345.patch.b28c6c8d5917@nixpkgs.nixlore.dev>
In-Reply-To: <598345@nixpkgs.nixlore.dev>
References: <598345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598345/commits/b28c6c8d5917675dee1369911055c8d27bcea9bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecf8ece025c145cd7e0c9a4365670f8d33a8fd8f)
---
 pkgs/by-name/me/meowlnir/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/meowlnir/package.nix b/pkgs/by-name/me/meowlnir/package.nix
index af178d4dc523..1d1596e17504 100644
--- a/pkgs/by-name/me/meowlnir/package.nix
+++ b/pkgs/by-name/me/meowlnir/package.nix
@@ -7,15 +7,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "meowlnir";
   version = "26.11";
-  tag = "v0.2611.0";
 
   src = fetchFromGitHub {
     owner = "maunium";
     repo = "meowlnir";
-    inherit tag;
+    tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
     hash = "sha256-HOh2+ZXR8289XZdydQtD4UjOHvJ5RsEsrbThu7tfwg0=";
   };
 
@@ -36,4 +35,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ sumnerevans ];
     mainProgram = "meowlnir";
   };
-}
+})
