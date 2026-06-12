From: "jecaro" <jeancharles.quillet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] id3: 0.81 -> 0.81-unstable-2026-06-07
Date: Fri, 12 Jun 2026 08:39:55 +0000
Message-ID: <530987.patch.976104a25af6@nixpkgs.nixlore.dev>
In-Reply-To: <530987@nixpkgs.nixlore.dev>
References: <530987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530987/commits/976104a25af63cb59f2745d7938c38a94b8a28ec
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/id3/fix-gcc15.patch | 12 ------------
 pkgs/by-name/id/id3/package.nix     | 11 +++--------
 2 files changed, 3 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/id/id3/fix-gcc15.patch

diff --git a/pkgs/by-name/id/id3/fix-gcc15.patch b/pkgs/by-name/id/id3/fix-gcc15.patch
deleted file mode 100644
index ddce9ac753fc..000000000000
--- a/pkgs/by-name/id/id3/fix-gcc15.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/fileops.c b/fileops.c
-index 1e70af1..9017bd0 100644
---- a/fileops.c
-+++ b/fileops.c
-@@ -68,7 +68,6 @@ FILE *ftemp(char *templ, const char *mode)
- #else
-     int fd = mkstemp(templ);
-     if(fd >= 0) {
--        FILE* fdopen();                         /* in case -ansi is used */
-         if(f = fdopen(fd, mode)) return f;
-         close(fd);
- #endif
diff --git a/pkgs/by-name/id/id3/package.nix b/pkgs/by-name/id/id3/package.nix
index 99be080a9af1..cd42d207ab36 100644
--- a/pkgs/by-name/id/id3/package.nix
+++ b/pkgs/by-name/id/id3/package.nix
@@ -7,20 +7,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "id3";
-  version = "0.81";
+  version = "0.81-unstable-2026-06-07";
 
   src = fetchFromGitHub {
     owner = "squell";
     repo = "id3";
-    rev = finalAttrs.version;
-    hash = "sha256-+h1wwgTB7CpbjyUAK+9BNRhmy83D+1I+cZ70E1m3ENk=";
+    rev = "6b78cd983a3eeb32eca515f5681ffbd8f73a5d95";
+    hash = "sha256-QOhGZCqkXzDJb+62nYCkvj9UDDuhAT/BXcXIrE70CwA=";
   };
 
-  patches = [
-    # https://github.com/squell/id3/pull/35
-    ./fix-gcc15.patch
-  ];
-
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   makeFlags = [ "prefix=$(out)" ];
