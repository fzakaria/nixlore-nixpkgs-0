From: "Mario Hros" <966992+k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openboardview: 9.95.0 -> 9.95.2
Date: Sun, 19 Oct 2025 17:10:02 +0000
Message-ID: <453563.patch.93016e9c40f9@nixpkgs.nixlore.dev>
In-Reply-To: <453563@nixpkgs.nixlore.dev>
References: <453563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453563/commits/93016e9c40f96da7e43d7a87649df0d2dd54e8c2
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openboardview/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
index 87ddc96dac2f..30f228235487 100644
--- a/pkgs/by-name/op/openboardview/package.nix
+++ b/pkgs/by-name/op/openboardview/package.nix
@@ -14,22 +14,21 @@
 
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
 
