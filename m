From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openboardview: 9.95.2 -> 10.0.0
Date: Wed, 08 Jul 2026 22:03:00 +0000
Message-ID: <539727.patch.01397f0372c6@nixpkgs.nixlore.dev>
In-Reply-To: <539727@nixpkgs.nixlore.dev>
References: <539727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539727/commits/01397f0372c643f056695da63b3b8d79ac3017fd
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/op/openboardview/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
index 793e6c4d3140..9026d43d8276 100644
--- a/pkgs/by-name/op/openboardview/package.nix
+++ b/pkgs/by-name/op/openboardview/package.nix
@@ -11,32 +11,26 @@
   fontconfig,
   gtk3,
   wrapGAppsHook3,
+  python3Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openboardview";
-  version = "9.95.2";
+  version = "10.0.0";
 
   src = fetchFromGitHub {
     owner = "OpenBoardView";
     repo = "OpenBoardView";
     tag = finalAttrs.version;
-    hash = "sha256-B5VnuycRt8h7Cz3FTIbhcGcXuA60zPCz0FMvFENTwws=";
+    hash = "sha256-rvCWzIbjEZOHh5diaeP4xVIRsMHqt4PGMuYOGfWvwhA=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-darwin-build.patch";
-      url = "https://github.com/OpenBoardView/OpenBoardView/commit/a1de2e5de908afd83eceed757260f6425314af2e.patch?full_index=1";
-      hash = "sha256-DK+K4F0+QGqaoWCyc8AvuIsaiTCqhAG6AsTNg2hegh0=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
     python3
+    python3Packages.jinja2
     wrapGAppsHook3
   ];
   buildInputs = [
