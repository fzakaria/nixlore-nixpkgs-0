From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tomato-c: 0-unstable-2024-04-19 -> 0-unstable-2025-11-11
Date: Fri, 03 Jul 2026 02:50:16 +0000
Message-ID: <538013.patch.928b96860960@nixpkgs.nixlore.dev>
In-Reply-To: <538013@nixpkgs.nixlore.dev>
References: <538013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538013/commits/928b968609605fb892983c655a73e93bcc88cf5c
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomato-c/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/to/tomato-c/package.nix b/pkgs/by-name/to/tomato-c/package.nix
index f4805f687175..fecab3baea9b 100644
--- a/pkgs/by-name/to/tomato-c/package.nix
+++ b/pkgs/by-name/to/tomato-c/package.nix
@@ -11,26 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomato-c";
-  version = "0-unstable-2024-04-19";
+  version = "0-unstable-2025-11-11";
 
   src = fetchFromGitHub {
     owner = "gabrielzschmitz";
     repo = "Tomato.C";
-    rev = "b3b85764362a7c120f3312f5b618102a4eac9f01";
-    hash = "sha256-7i+vn1dAK+bAGpBlKTnSBUpyJyRiPc7AiUF/tz+RyTI=";
+    rev = "590224cbbf0f53f09d33080c4e83797a11ad02d1";
+    hash = "sha256-TVvCqWWjfFHcFOMEO9frfrs9638cOjkV8yvqavdzdmI=";
   };
 
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "sudo " ""
-    substituteInPlace notify.c \
-      --replace-fail "/usr/local" "${placeholder "out"}"
-    substituteInPlace util.c \
-      --replace-fail "/usr/local" "${placeholder "out"}"
-    substituteInPlace tomato.desktop \
-      --replace-fail "/usr/local" "${placeholder "out"}"
-  '';
-
   nativeBuildInputs = [
     makeWrapper
     pkg-config
