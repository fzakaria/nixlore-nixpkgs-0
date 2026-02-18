From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.lxqt-config: 2.3.0 -> 2.3.1
Date: Wed, 18 Feb 2026 23:31:37 +0000
Message-ID: <491911.patch.cafe187c3a6d@nixpkgs.nixlore.dev>
In-Reply-To: <491911@nixpkgs.nixlore.dev>
References: <491911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491911/commits/cafe187c3a6d21742e19c0ff8150eed0acaa7bf9
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lxqt/lxqt-config/releases/tag/2.3.1
Diff: https://github.com/lxqt/lxqt-config/compare/2.3.0...2.3.1
---
 pkgs/desktops/lxqt/lxqt-config/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index f78d5f043c90..7ef745b30049 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -26,15 +26,15 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lxqt-config";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "lxqt-config";
-    rev = version;
-    hash = "sha256-2CAQeX2X0DPmgOaAEJoCLtgjFT+Z6epc/dUCbaEIlB0=";
+    tag = finalAttrs.version;
+    hash = "sha256-2fviPhSBwUU9jg3217PLbREh8MkArd2Uc4bhFXo2J7U=";
   };
 
   nativeBuildInputs = [
@@ -86,4 +86,4 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.lxqt ];
   };
 
-}
+})
