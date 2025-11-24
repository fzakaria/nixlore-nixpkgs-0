From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] croc: Use finalAttrs
Date: Mon, 24 Nov 2025 17:03:04 +0000
Message-ID: <464629.patch.538737e48b23@nixpkgs.nixlore.dev>
In-Reply-To: <464629@nixpkgs.nixlore.dev>
References: <464629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464629/commits/538737e48b23ab5697c7d4c8001c1d843eb1048b
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 253fa34ab9ca..1b65046c17e2 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -9,14 +9,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "croc";
   version = "10.3.1";
 
   src = fetchFromGitHub {
     owner = "schollz";
     repo = "croc";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-oNk4ReqteTeWKjsmVPC2yVRv1A9WN9jUbiT40flfM+o=";
   };
 
@@ -74,4 +74,4 @@ buildGoModule rec {
     ];
     mainProgram = "croc";
   };
-}
+})
