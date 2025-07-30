From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wasilibc: 22-unstable-2024-10-26 -> 27-unstable-2025-07-27
Date: Wed, 30 Jul 2025 12:56:53 +0000
Message-ID: <429596.patch.9c0c6b382654@nixpkgs.nixlore.dev>
In-Reply-To: <429596@nixpkgs.nixlore.dev>
References: <429596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429596/commits/9c0c6b382654ccd479cb50b2d6e997cfdd0ba8fa
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the wasilibc to the current release.

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/wa/wasilibc/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index 4ec6324d61c1..54dbd7d0a139 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "wasilibc";
-  version = "22-unstable-2024-10-16";
+  version = "27-unstable-2025-07-27";
 in
 stdenvNoLibc.mkDerivation {
   inherit pname version;
@@ -16,8 +16,8 @@ stdenvNoLibc.mkDerivation {
   src = buildPackages.fetchFromGitHub {
     owner = "WebAssembly";
     repo = "wasi-libc";
-    rev = "98897e29fcfc81e2b12e487e4154ac99188330c4";
-    hash = "sha256-NFKhMJj/quvN3mR7lmxzA9w46KhX92iG0rQA9qDeS8I=";
+    rev = "3f7eb4c7d6ede4dde3c4bffa6ed14e8d656fe93f";
+    hash = "sha256-RIjph1XdYc1aGywKks5JApcLajbNFEuWm+Wy/GMHddg=";
     fetchSubmodules = true;
   };
 
@@ -31,6 +31,7 @@ stdenvNoLibc.mkDerivation {
   postPatch = ''
     substituteInPlace Makefile \
       --replace "-Werror" ""
+    patchShebangs scripts/
   '';
 
   preBuild = ''
