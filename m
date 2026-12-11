From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libfolia: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:47:45 +0000
Message-ID: <600713.patch.059db10fca0d@nixpkgs.nixlore.dev>
In-Reply-To: <600713@nixpkgs.nixlore.dev>
References: <600713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600713/commits/059db10fca0dd7f2e0868cee97e7e28c03fe35e9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfolia/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfolia/package.nix b/pkgs/by-name/li/libfolia/package.nix
index e7ec14c607b9..6f954fcffd2a 100644
--- a/pkgs/by-name/li/libfolia/package.nix
+++ b/pkgs/by-name/li/libfolia/package.nix
@@ -26,14 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6GkySWGw5bJQkIRaYnrCch7ave3A8j2aY4GG79PwyrU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    libtool
+    autoconf-archive
   ];
   buildInputs = [
     bzip2
-    libtool
-    autoconf-archive
     libtar
     libxml2
     icu
