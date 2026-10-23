From: "dfdgsdfg" <dfdgsdfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kime: drop CARGO_BUILD_JOBS override
Date: Fri, 23 Oct 2026 02:29:55 +0000
Message-ID: <577631.patch.8fc343ed6c36@nixpkgs.nixlore.dev>
In-Reply-To: <577631@nixpkgs.nixlore.dev>
References: <577631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577631/commits/8fc343ed6c3656e1d925c87016d6b48c0e040a9f
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook now exports CARGO_BUILD_JOBS.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/ki/kime/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index ca1cf7d2c3fb..f2af6c2b68a2 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -95,10 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
     export PKG_CONFIG_PATH="${qt6.qtbase}/lib/pkgconfig''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
   '';
 
-  preBuild = ''
-    export CARGO_BUILD_JOBS="$NIX_BUILD_CORES"
-  '';
-
   doCheck = true;
   checkPhase = ''
     runHook preCheck
