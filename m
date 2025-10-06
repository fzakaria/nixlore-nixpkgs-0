From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wvkbd: remove unnecessary `PKG_CONFIG` patch
Date: Mon, 06 Oct 2025 03:54:10 +0000
Message-ID: <449014.patch.55c1dc7eb446@nixpkgs.nixlore.dev>
In-Reply-To: <449014@nixpkgs.nixlore.dev>
References: <449014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449014/commits/55c1dc7eb4464b948f63131f47d30941b6c2a8f7
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream Makefile reads `PKG_CONFIG` from the environment,
we don't need any extra patching for it to be found.

<https://github.com/jjsullivan5196/wvkbd/blob/ed702f956216b5c638121763687ac5aa305bfba0/Makefile#L13>
---
 pkgs/by-name/wv/wvkbd/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
index 8977315072c0..98b86183f38e 100644
--- a/pkgs/by-name/wv/wvkbd/package.nix
+++ b/pkgs/by-name/wv/wvkbd/package.nix
@@ -24,11 +24,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-RfZbPAaf8UB4scUZ9XSL12QZ4UkYMzXqfmNt9ObOgQ0=";
   };
 
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "pkg-config" "$PKG_CONFIG"
-  '';
-
   nativeBuildInputs = [
     pkg-config
     scdoc
