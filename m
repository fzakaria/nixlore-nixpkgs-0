From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcec: 7.1.1 -> 8.1.7
Date: Wed, 22 Jul 2026 20:43:39 +0000
Message-ID: <544675.patch.3e4acacb9ae9@nixpkgs.nixlore.dev>
In-Reply-To: <544675@nixpkgs.nixlore.dev>
References: <544675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544675/commits/3e4acacb9ae9241ddf9167f3fcab0e66c2b79f5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libcec/package.nix b/pkgs/by-name/li/libcec/package.nix
index b9ae94e68be2..bc0c3d292115 100644
--- a/pkgs/by-name/li/libcec/package.nix
+++ b/pkgs/by-name/li/libcec/package.nix
@@ -12,18 +12,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcec";
-  version = "7.1.1";
+  version = "8.1.7";
 
   src = fetchFromGitHub {
     owner = "Pulse-Eight";
     repo = "libcec";
     rev = "libcec-${finalAttrs.version}";
-    sha256 = "sha256-t8GUQKWTcxjyaAlsTP4C+heYiVYowG7x+fmjHPND7As=";
+    sha256 = "sha256-teh4w6pDn0HJ9W0FnqhnMYFBd6JxgK9QYfVqYHXviiI=";
   };
 
   # Fix dlopen path
   postPatch = ''
-    substituteInPlace include/cecloader.h --replace "\"libcec." "\"$out/lib/libcec."
+    substituteInPlace include/cecloader.h --replace-fail "\"libcec." "\"$out/lib/libcec."
   '';
 
   nativeBuildInputs = [
