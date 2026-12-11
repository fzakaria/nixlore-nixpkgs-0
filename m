From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] minicom: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:44 +0000
Message-ID: <600698.patch.a9f66de52157@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/a9f66de52157472a79549c9079950ca5a47d51a1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minicom/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mi/minicom/package.nix b/pkgs/by-name/mi/minicom/package.nix
index 21ac27165cda..ee1c68de5f32 100644
--- a/pkgs/by-name/mi/minicom/package.nix
+++ b/pkgs/by-name/mi/minicom/package.nix
@@ -3,11 +3,13 @@
   stdenv,
   fetchFromGitLab,
   autoreconfHook,
+  bashNonInteractive,
   makeWrapper,
   pkg-config,
   lrzsz,
   ncurses,
   libiconv,
+  libintl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Gj7inEj630krn2IU/XTWql11vIRh3Pl5U73J3BcGYpY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebang of xminicom
+    libintl # NLS where libc has no gettext
     ncurses
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
