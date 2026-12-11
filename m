From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] davmail: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:40 +0000
Message-ID: <600698.patch.1e9d2ff52e6c@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/1e9d2ff52e6cf418367c2b63979592633df75905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davmail/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
index 93644598af2b..2d2f16c6edc9 100644
--- a/pkgs/by-name/da/davmail/package.nix
+++ b/pkgs/by-name/da/davmail/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   lib,
   nix-update-script,
   makeWrapper,
@@ -38,12 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     ant
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of share/davmail/davmail
     jre'
   ];
 
