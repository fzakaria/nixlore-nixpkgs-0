From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qcad: migrate rec to finalAttrs
Date: Wed, 11 Feb 2026 04:50:36 +0000
Message-ID: <489318.patch.4f29bdf8a22d@nixpkgs.nixlore.dev>
In-Reply-To: <489318@nixpkgs.nixlore.dev>
References: <489318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489318/commits/4f29bdf8a22d275368d41f20badf45cf9d4a9964
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qcad/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
index 6e8cc25a4810..1d273cbb30b9 100644
--- a/pkgs/applications/misc/qcad/default.nix
+++ b/pkgs/applications/misc/qcad/default.nix
@@ -17,15 +17,15 @@
   wrapQtAppsHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qcad";
   version = "3.32.6.0";
 
   src = fetchFromGitHub {
-    name = "qcad-${version}-src";
+    name = "${finalAttrs.pname}-${finalAttrs.version}-src";
     owner = "qcad";
     repo = "qcad";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-7PckPPD7CWd+IQWTLhr5+vizIjPpRdva2yDOyC6t0Uc=";
   };
 
@@ -136,4 +136,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ yvesf ];
     platforms = qtbase.meta.platforms;
   };
-}
+})
