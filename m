From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] frog: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:47:44 +0000
Message-ID: <600713.patch.d0a1245bfa9b@nixpkgs.nixlore.dev>
In-Reply-To: <600713@nixpkgs.nixlore.dev>
References: <600713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600713/commits/d0a1245bfa9b2f6354f3972e0dc309f575fa4d0d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frog/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frog/package.nix b/pkgs/by-name/fr/frog/package.nix
index fd1563e1ebc7..9452bdab99e7 100644
--- a/pkgs/by-name/fr/frog/package.nix
+++ b/pkgs/by-name/fr/frog/package.nix
@@ -32,15 +32,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+oao0aOhXAnXnWbfZXcCzBFER8Q8TaYciAVQHlZ1D+E=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    autoconf-archive
   ];
   buildInputs = [
     bzip2
     libtar
     libtool
-    autoconf-archive
     libxml2
     icu
     libexttextcat
