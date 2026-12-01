From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] w3m: fix installation of translations
Date: Tue, 01 Dec 2026 11:56:19 +0000
Message-ID: <596075.patch.b65656633424@nixpkgs.nixlore.dev>
In-Reply-To: <596075@nixpkgs.nixlore.dev>
References: <596075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596075/commits/b656566334246d08088a4301c2b8ddd9c74cf1bb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

po/Makefile.in.in uses $(mkdir_p), but configure.ac never substitutes
@mkdir_p@, so "make install" in po/ failed without failing the build and
no translations were installed.
---
 pkgs/by-name/w3/w3m/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 759db5bcf6a7..dde7ae2538df 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -83,7 +83,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   # The Makefiles hardcode AR=ar, so it has to be overridden on the command
   # line for cross-compilation.
-  makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
+  makeFlags = [
+    "AR=${stdenv.cc.bintools.targetPrefix}ar"
+    "mkdir_p=mkdir -p"
+  ];
 
   env = {
     NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isSunOS "-lsocket -lnsl";
