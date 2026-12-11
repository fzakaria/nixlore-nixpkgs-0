From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mbt: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:47:46 +0000
Message-ID: <600713.patch.e6c8ccf4e36c@nixpkgs.nixlore.dev>
In-Reply-To: <600713@nixpkgs.nixlore.dev>
References: <600713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600713/commits/e6c8ccf4e36c8e5fe3a4e7a54644909c9ae10c94
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mb/mbt/package.nix b/pkgs/by-name/mb/mbt/package.nix
index 608bad06e32b..2090c1dcc73d 100644
--- a/pkgs/by-name/mb/mbt/package.nix
+++ b/pkgs/by-name/mb/mbt/package.nix
@@ -27,15 +27,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GBjLkQV+y3x+b+Jw0/Ni3q6zM03Ilk4IgGMteKq+cM0=";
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
     ticcutils
