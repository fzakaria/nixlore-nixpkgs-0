From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] timbl: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:47:47 +0000
Message-ID: <600713.patch.7b6e9d66f964@nixpkgs.nixlore.dev>
In-Reply-To: <600713@nixpkgs.nixlore.dev>
References: <600713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600713/commits/7b6e9d66f964f01d6c75ed76cc2e374c8ee39c5a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timbl/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timbl/package.nix b/pkgs/by-name/ti/timbl/package.nix
index c61967494d49..71d92abd8b8d 100644
--- a/pkgs/by-name/ti/timbl/package.nix
+++ b/pkgs/by-name/ti/timbl/package.nix
@@ -27,15 +27,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DzHVUb+inFQ4Z0zrAUuO1+4775ZLMp/gDyN8x7z8EKI=";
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
     libtar
-    libtool
-    autoconf-archive
     libxml2
     icu
     ticcutils
