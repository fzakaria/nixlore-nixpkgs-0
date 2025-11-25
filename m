From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openboardview: 9.95.0 -> 9.95.2
Date: Tue, 25 Nov 2025 21:43:23 +0000
Message-ID: <465066.patch.ece3cb267748@nixpkgs.nixlore.dev>
In-Reply-To: <465066@nixpkgs.nixlore.dev>
References: <465066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465066/commits/ece3cb2677484c8f97e0c4560dbcb340b1b1fc4a
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/op/openboardview/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
index 3b65f339ecfe..7a3a1409ac1d 100644
--- a/pkgs/by-name/op/openboardview/package.nix
+++ b/pkgs/by-name/op/openboardview/package.nix
@@ -15,22 +15,21 @@
 
 stdenv.mkDerivation rec {
   pname = "openboardview";
-  version = "9.95.0";
+  version = "9.95.2";
 
   src = fetchFromGitHub {
     owner = "OpenBoardView";
     repo = "OpenBoardView";
     tag = version;
-    hash = "sha256-sKDDOPpCagk7rBRlMlZhx+RYYbtoLzJsrnL8qKZMKW8=";
+    hash = "sha256-B5VnuycRt8h7Cz3FTIbhcGcXuA60zPCz0FMvFENTwws=";
     fetchSubmodules = true;
   };
 
   patches = [
-    # Fix gcc-13 build failure
     (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/OpenBoardView/OpenBoardView/commit/b03d0f69ec1611f5eb93f81291b4ba8c58cd29eb.patch";
-      hash = "sha256-Hp7KgzulPC2bPtRsd6HJrTLu0oVoQEoBHl0p2DcOLQw=";
+      name = "fix-darwin-build.patch";
+      url = "https://github.com/OpenBoardView/OpenBoardView/commit/a1de2e5de908afd83eceed757260f6425314af2e.patch?full_index=1";
+      hash = "sha256-DK+K4F0+QGqaoWCyc8AvuIsaiTCqhAG6AsTNg2hegh0=";
     })
   ];
 
