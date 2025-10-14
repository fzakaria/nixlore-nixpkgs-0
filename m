From: "netcrns" <crns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mudlet: 4.17.2 -> 4.19.1
Date: Tue, 14 Oct 2025 03:26:19 +0000
Message-ID: <451846.patch.088889b20a9f@nixpkgs.nixlore.dev>
In-Reply-To: <451846@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846/commits/088889b20a9ff787a8778036a91fa6066d3d5bcc
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per #445447, this introduces an upstream patch
to update `cmake_minimum_required` to `3.25.1`
(thanks to @iedame for making sure this works)

this also removes the darwin-AppKit patch, as that
commit is merged in `Mudlet-4.19.1`
---
 pkgs/games/mudlet/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 70beede3d01f..aca5db7c4707 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -58,21 +58,21 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mudlet";
-  version = "4.17.2";
+  version = "4.19.1";
 
   src = fetchFromGitHub {
     owner = "Mudlet";
     repo = "Mudlet";
     rev = "Mudlet-${version}";
     fetchSubmodules = true;
-    hash = "sha256-K75frptePKfHeGQNXaX4lKsLwO6Rs6AAka6hvP8MA+k=";
+    hash = "sha256-I4RRIfHw9kZwxMlc9pvdtwPpq9EvNJU69WpGgZ+0uiw=";
   };
 
   patches = [
     (fetchpatch {
-      name = "darwin-AppKit.patch";
-      url = "https://github.com/Mudlet/Mudlet/commit/68cdd404f81a6d16c80068c45fe0f10802f08d9e.patch";
-      hash = "sha256-74FtcjOR/lu9ohtcoup0+gUfCQRznO48zMmb97INhdY=";
+      name = "cmake4-fix.patch";
+      url = "https://github.com/Mudlet/Mudlet/commit/933f2551fe3084f0fad6d8b971c6176fe154d8d7.patch?full_index=1";
+      hash = "sha256-MElSRhTaT1a5r/Pz3e7MTrzq0krjdspgW0woAB2C8jc=";
     })
   ];
 
