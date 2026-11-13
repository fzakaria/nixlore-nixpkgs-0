From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bugdom: fix build on darwin
Date: Fri, 13 Nov 2026 05:40:20 +0000
Message-ID: <587514.patch.5daa7d0bc335@nixpkgs.nixlore.dev>
In-Reply-To: <587514@nixpkgs.nixlore.dev>
References: <587514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587514/commits/5daa7d0bc3353a74863a0c01e8452e998fc764ab
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bu/bugdom/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bu/bugdom/package.nix b/pkgs/by-name/bu/bugdom/package.nix
index abb1511068bb..7935c0d9a91d 100644
--- a/pkgs/by-name/bu/bugdom/package.nix
+++ b/pkgs/by-name/bu/bugdom/package.nix
@@ -46,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSDL2_INCLUDE_DIRS=${lib.getInclude SDL2}/include/SDL2"
   ];
 
+  # The game data has nothing to strip, and strip segfaults on some of its textures
+  ${if stdenv.hostPlatform.isDarwin then "stripExclude" else null} = [
+    "Applications/Bugdom.app/Contents/Resources/*"
+  ];
+
   installPhase = ''
     runHook preInstall
 
