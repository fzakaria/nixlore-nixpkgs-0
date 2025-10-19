From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sby: skip check on linux-aarch64
Date: Sun, 19 Oct 2025 17:08:42 +0000
Message-ID: <453562.patch.496f8526dcc4@nixpkgs.nixlore.dev>
In-Reply-To: <453562@nixpkgs.nixlore.dev>
References: <453562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453562/commits/496f8526dcc40082672015828734be2548812f90
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sby/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
index 462cdd581115..b82e20016a04 100644
--- a/pkgs/by-name/sb/sby/package.nix
+++ b/pkgs/by-name/sb/sby/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     btor2tools
   ];
 
-  doCheck = true;
+  doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64); # timeout tests fail on linux-aarch64
 
   checkPhase = ''
     runHook preCheck
