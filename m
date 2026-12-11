From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] sfeed: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:26:56 +0000
Message-ID: <600701.patch.695ffb44c20e@nixpkgs.nixlore.dev>
In-Reply-To: <600701@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701/commits/695ffb44c20e43314f73a86b7c3461c486c91d8c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfeed/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sf/sfeed/package.nix b/pkgs/by-name/sf/sfeed/package.nix
index 96b1067b3a57..7b3e9344fac4 100644
--- a/pkgs/by-name/sf/sfeed/package.nix
+++ b/pkgs/by-name/sf/sfeed/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchgit,
+  bashNonInteractive,
   ncurses,
 }:
 
@@ -15,7 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-4ItAZ3HYmFc/OlUErAhUANm/BkeCIHvPtriWn9N29lg=";
   };
 
-  buildInputs = [ ncurses ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the sfeed_* shell scripts
+    ncurses
+  ];
 
   makeFlags = [
     "RANLIB:=$(RANLIB)"
