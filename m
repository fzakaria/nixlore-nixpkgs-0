From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsokoban: support darwin
Date: Sat, 22 Nov 2025 16:42:31 +0000
Message-ID: <464042.patch.73f2370ce793@nixpkgs.nixlore.dev>
In-Reply-To: <464042@nixpkgs.nixlore.dev>
References: <464042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464042/commits/73f2370ce79376b58c46d3118c8d435549339e51
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsokoban/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xs/xsokoban/package.nix b/pkgs/by-name/xs/xsokoban/package.nix
index cf36c5d16418..e1b44c2ebce0 100644
--- a/pkgs/by-name/xs/xsokoban/package.nix
+++ b/pkgs/by-name/xs/xsokoban/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     substituteInPlace Makefile.in --replace 4755 0755
+    substituteInPlace externs.h --replace 'malloc.h' 'stdlib.h'
   '';
 
   preConfigure = ''
@@ -65,6 +66,6 @@ stdenv.mkDerivation rec {
     mainProgram = "xsokoban";
     license = licenses.publicDomain;
     maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
