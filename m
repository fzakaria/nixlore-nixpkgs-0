From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] windows.libgnurx: Clean up derivation
Date: Fri, 01 Aug 2025 16:38:00 +0000
Message-ID: <430163.patch.a5056195ceee@nixpkgs.nixlore.dev>
In-Reply-To: <430163@nixpkgs.nixlore.dev>
References: <430163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430163/commits/a5056195ceee71835be3d0c77565804c2b22083b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/libgnurx/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/windows/libgnurx/default.nix b/pkgs/os-specific/windows/libgnurx/default.nix
index c67a52ef93be..a57487c86b1a 100644
--- a/pkgs/os-specific/windows/libgnurx/default.nix
+++ b/pkgs/os-specific/windows/libgnurx/default.nix
@@ -3,16 +3,13 @@
   stdenv,
   fetchurl,
 }:
-
-let
-  version = "2.5.1";
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libgnurx";
-  inherit version;
+  version = "2.5.1";
+
   src = fetchurl {
-    url = "mirror://sourceforge/mingw/Other/UserContributed/regex/mingw-regex-${version}/mingw-${pname}-${version}-src.tar.gz";
-    sha256 = "0xjxcxgws3bblybw5zsp9a4naz2v5bs1k3mk8dw00ggc0vwbfivi";
+    url = "mirror://sourceforge/mingw/Other/UserContributed/regex/mingw-regex-${finalAttrs.version}/mingw-libgnurx-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-cUe3+AbsPQB4Q7OOGfQqW3xliUpX/8KXp2sNzV9nXXY=";
   };
 
   # file looks for libgnurx.a when compiling statically
@@ -27,4 +24,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.windows;
     teams = [ lib.teams.windows ];
   };
-}
+})
