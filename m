From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tipp10: migrate to by-name, switch to finalAttrs & tag
Date: Mon, 12 Jan 2026 22:49:55 +0000
Message-ID: <479513.patch.de3a28fbae49@nixpkgs.nixlore.dev>
In-Reply-To: <479513@nixpkgs.nixlore.dev>
References: <479513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479513/commits/de3a28fbae492c4eed25cef98dd1d5e91e2d31e7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tipp10/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tipp10/package.nix b/pkgs/by-name/ti/tipp10/package.nix
index 258fd9aa992f..34649a5b843f 100644
--- a/pkgs/by-name/ti/tipp10/package.nix
+++ b/pkgs/by-name/ti/tipp10/package.nix
@@ -6,14 +6,14 @@
   qt6,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tipp10";
   version = "3.3.4";
 
   src = fetchFromGitLab {
     owner = "tipp10";
     repo = "tipp10";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-q5D+8Z9dNpCXgRQtVC+0RBHK2szv7M+dwlmW4H7j2qg=";
   };
 
@@ -35,4 +35,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = lib.platforms.all;
   };
-}
+})
