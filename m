From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nunicode: modernize
Date: Sat, 15 Aug 2026 16:24:06 +0000
Message-ID: <553029.patch.95c8a813b3f9@nixpkgs.nixlore.dev>
In-Reply-To: <553029@nixpkgs.nixlore.dev>
References: <553029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553029/commits/95c8a813b3f9f2fdd3ea909322f1b77045a53c1f
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nunicode/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nu/nunicode/package.nix b/pkgs/by-name/nu/nunicode/package.nix
index eb62e9368f3b..8849e7eb14d7 100644
--- a/pkgs/by-name/nu/nunicode/package.nix
+++ b/pkgs/by-name/nu/nunicode/package.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "nunicode";
   version = "1.11.1";
 
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "sqlite"
@@ -37,10 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
       'install(TARGETS nusqlite3 DESTINATION "${placeholder "sqlite"}/lib")'
   '';
 
-  nativeBuildInputs = [
-    cmake
-    sqlite
-  ];
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ sqlite ];
+
+  nativeCheckInputs = [ sqlite ];
 
   # avoid name-clash on case-insensitive filesystems
   cmakeBuildDir = "build-dir";
