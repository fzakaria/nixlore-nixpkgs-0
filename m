From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qman: use patchShebangs
Date: Tue, 30 Jun 2026 12:24:58 +0000
Message-ID: <537030.patch.82bd6b023698@nixpkgs.nixlore.dev>
In-Reply-To: <537030@nixpkgs.nixlore.dev>
References: <537030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537030/commits/82bd6b023698863e489c7fe1f7897ec1037abe20
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qman/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/qm/qman/package.nix b/pkgs/by-name/qm/qman/package.nix
index f686f7168a1b..e2dd7e386912 100644
--- a/pkgs/by-name/qm/qman/package.nix
+++ b/pkgs/by-name/qm/qman/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  runtimeShell,
   man-db,
   groff,
   xdg-utils,
@@ -34,8 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace src/qman_tests_list.sh \
-      --replace-fail "/usr/bin/env bash" ${runtimeShell}
+    patchShebangs --build src/qman_tests_list.sh
     substituteInPlace src/config_def.py \
       --replace-fail "/usr/bin/man" ${man-db}/bin/man \
       --replace-fail "/usr/bin/groff" ${groff}/bin/groff \
