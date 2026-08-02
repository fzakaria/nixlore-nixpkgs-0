From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] open-apple-macros: derive tag from version, add changelog
Date: Sun, 02 Aug 2026 19:15:44 +0000
Message-ID: <548520.patch.9fb2bfadbfc4@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520/commits/9fb2bfadbfc42116f12d906a21aef0e19310003f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/open-apple-macros/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix
index 24927ea1c11e..e34f9f046f03 100644
--- a/pkgs/by-name/op/open-apple-macros/package.nix
+++ b/pkgs/by-name/op/open-apple-macros/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "xtool-org";
     repo = "OpenAppleMacros";
-    tag = "v1.3.0";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-qZQ3SH97bS/diA2gHOuVBlLgpNAeDW1IwebJLl2nN3M=";
   };
 
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/xtool-org/OpenAppleMacros";
+    changelog = "https://github.com/xtool-org/OpenAppleMacros/releases/tag/${finalAttrs.src.tag}";
     description = "Open source reimplementation of Xcode-only Swift macros";
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
     license = lib.licenses.mit;
