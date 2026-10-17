From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wla-dx: 10.6 -> 10.7
Date: Sat, 17 Oct 2026 11:11:28 +0000
Message-ID: <575214.patch.5d9b08ca4ca0@nixpkgs.nixlore.dev>
In-Reply-To: <575214@nixpkgs.nixlore.dev>
References: <575214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575214/commits/5d9b08ca4ca0d5f149802bf1d9fc9e767605d614
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wla-dx/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wl/wla-dx/package.nix b/pkgs/by-name/wl/wla-dx/package.nix
index beb4efff2f31..a57b6dc142dc 100644
--- a/pkgs/by-name/wl/wla-dx/package.nix
+++ b/pkgs/by-name/wl/wla-dx/package.nix
@@ -2,29 +2,20 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wla-dx";
-  version = "10.6";
+  version = "10.7";
 
   src = fetchFromGitHub {
     owner = "vhelin";
     repo = "wla-dx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t+X1Y1NhAGi4NOPik2fuLZAR3A7NQMAkSgWvqAFaIik=";
+    hash = "sha256-HLoPWEVjyFLrYGjeKAqyhvF1OS09Ao2UJBL5fj3L5QA=";
   };
 
-  patches = [
-    # bymp minimum required cmake
-    (fetchpatch {
-      url = "https://github.com/vhelin/wla-dx/commit/6fa1f673f010e4fa4571c40929019cd7e67d1bbd.patch?full_index=1";
-      hash = "sha256-SBjTzJxJ8XL9h2fMtjYu9RkaH8H/V+pFdiAobL2D98Y=";
-    })
-  ];
-
   installPhase = ''
     runHook preInstall
 
