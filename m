From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ios-safari-remote-debug: switch src to fetchgit
Date: Sun, 21 Dec 2025 22:55:49 +0000
Message-ID: <473105.patch.b9646430bdf6@nixpkgs.nixlore.dev>
In-Reply-To: <473105@nixpkgs.nixlore.dev>
References: <473105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473105/commits/b9646430bdf66f3fdc6448cf5f2563b6199315a9
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ios-safari-remote-debug/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/io/ios-safari-remote-debug/package.nix b/pkgs/by-name/io/ios-safari-remote-debug/package.nix
index 339418666d21..0986c2f83f43 100644
--- a/pkgs/by-name/io/ios-safari-remote-debug/package.nix
+++ b/pkgs/by-name/io/ios-safari-remote-debug/package.nix
@@ -1,21 +1,18 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchgit,
 }:
 
 buildGoModule rec {
   pname = "ios-safari-remote-debug";
   version = "unstable-2024-09-09";
 
-  src = fetchFromGitea {
-    domain = "git.gay";
-    owner = "besties";
-    repo = "ios-safari-remote-debug";
+  src = fetchgit {
+    url = "https://git.gay/besties/ios-safari-remote-debug.git";
     rev = "b3c69873997c08fce83c48a5ab42f5a2354efdf2";
     hash = "sha256-Hh/CeH0ba4uPMlEo+OZ3w36pTpsW6OLtYIE5v6dkUjo=";
   };
-
   vendorHash = "sha256-O8Dr4UAISZmCUGao0cBnAx4dUJm6+u4Swiw0H5NVeeA=";
 
   patches = [ ./add-permissions-to-the-output-directory.patch ];
