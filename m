From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] bbedit: use _7zz unpack hook
Date: Fri, 11 Sep 2026 02:40:57 +0000
Message-ID: <562093.patch.3f7bf515e755@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/3f7bf515e755de07ceab7cc23c0b12e6e957da2a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _7zz unpack hook now passes -sns- -snld by default.
---
 pkgs/by-name/bb/bbedit/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/bb/bbedit/package.nix b/pkgs/by-name/bb/bbedit/package.nix
index b9ce3471371b..e2a82850ce15 100644
--- a/pkgs/by-name/bb/bbedit/package.nix
+++ b/pkgs/by-name/bb/bbedit/package.nix
@@ -18,11 +18,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ _7zz ];
 
-  # 7zz extracts APFS alternate data streams as separate files, breaking the seal
-  postUnpack = ''
-    find . -name "*:com.apple.*" -delete
-  '';
-
   installPhase = ''
     runHook preInstall
 
