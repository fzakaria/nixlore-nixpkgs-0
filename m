From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tomlc17: fix update script
Date: Fri, 02 Jan 2026 16:29:44 +0000
Message-ID: <476280.patch.22f2d93996e7@nixpkgs.nixlore.dev>
In-Reply-To: <476280@nixpkgs.nixlore.dev>
References: <476280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476280/commits/22f2d93996e7fd2d038130a7f78df4b70af72cce
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/to/tomlc17/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tomlc17/package.nix b/pkgs/by-name/to/tomlc17/package.nix
index d8269d8c53db..84a43664f863 100644
--- a/pkgs/by-name/to/tomlc17/package.nix
+++ b/pkgs/by-name/to/tomlc17/package.nix
@@ -22,7 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     "prefix=${placeholder "out"}"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^R(.*)" ];
+  };
 
   meta = {
     homepage = "https://github.com/cktan/tomlc17";
