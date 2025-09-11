From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] ma: 11 -> 13
Date: Thu, 11 Sep 2025 17:06:29 +0000
Message-ID: <442100.patch.e42bb7e72fb7@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/e42bb7e72fb7a2365bb56c21a6810d064df29e02
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog (from README):

13
    - Fix quoting issue with plumbing (thanks to "sterni").

12
    - Selection of word under the mouse cursor does not include
      "," or ";".
    - Selecting an initial position when opening a fresh window
      tries harder to make the selection visible.
    - C-r selects to end of file.
    - ESC now records the position after a button press moves
      the insertion point (this is more according to how I
      understand the behaviour in sam/acme).
    - B3 on address that involves search starts the search at
      the insertion point, not at the start of the file.
---
 pkgs/by-name/ma/ma/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
index 738b6efc091b..ec177d76958d 100644
--- a/pkgs/by-name/ma/ma/package.nix
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -7,15 +7,15 @@
 
 stdenv.mkDerivation {
   pname = "ma";
-  version = "11";
+  version = "13";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20250511210225/http://call-with-current-continuation.org/ma/ma.tar.gz";
-    hash = "sha256-1UVxXbN2jSNm13BjyoN3jbKtkO3DUEEHaDOC2Ibbxf4=";
+    url = "https://web.archive.org/web/20250829110226/http://call-with-current-continuation.org/ma/ma.tar.gz";
+    hash = "sha256-QNt4ctcu4/xJY2eud+kp5paPUnLsRhK7D2nJ0LBIvIo=";
   };
 
   postPatch = ''
-    substituteInPlace ./build --replace-fail gcc ${lib.getExe stdenv.cc}
+    substituteInPlace ./build --replace-fail cc ${lib.getExe stdenv.cc}
   '';
 
   buildInputs = [
@@ -43,6 +43,7 @@ stdenv.mkDerivation {
     description = "Minimalistic variant of the Acme editor";
     homepage = "http://call-with-current-continuation.org/ma/ma.html";
     mainProgram = "ma";
+    maintainers = [ lib.maintainers.sternenseemann ];
     # Per the README:
     # > All of MA's source code is hereby placed in the public domain
     license = lib.licenses.publicDomain;
