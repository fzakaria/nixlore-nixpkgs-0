From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eli: enable strictDeps
Date: Mon, 23 Nov 2026 16:06:11 +0000
Message-ID: <592174.patch.5daf93d096c2@nixpkgs.nixlore.dev>
In-Reply-To: <592174@nixpkgs.nixlore.dev>
References: <592174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592174/commits/5daf93d096c2e90a305a9727b74a71a05a4d791d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index 8114013f1baf..ca184d58a684 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -7,6 +7,7 @@
   tcl,
   fontconfig,
   tk,
+  bashNonInteractive,
   ncurses,
   libxt,
   libxext,
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     ncurses
     fontconfig
     libx11.dev
@@ -61,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  strictDeps = true;
+
   # skip interactive browser check
   buildFlags = [ "nobrowsers" ];
 
