From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffutils: disable getopt-gnu/posix tests on gnu -> musl cross
Date: Sat, 11 Oct 2025 22:00:53 +0000
Message-ID: <451147.patch.42364f3a0fcf@nixpkgs.nixlore.dev>
In-Reply-To: <451147@nixpkgs.nixlore.dev>
References: <451147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451147/commits/42364f3a0fcf08e339615c6641a872edf6e599a1
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/diffutils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
index d82686d98c3e..d9ecc1e264e9 100644
--- a/pkgs/tools/text/diffutils/default.nix
+++ b/pkgs/tools/text/diffutils/default.nix
@@ -58,6 +58,11 @@ stdenv.mkDerivation rec {
       ''
         sed -i -E 's:test-time::g' gnulib-tests/Makefile.in
       ''
+    else if (stdenv.buildPlatform.isGnu && stdenv.hostPlatform.isMusl) then
+      ''
+        sed -i -E 's:test-getopt-gnu::g' gnulib-tests/Makefile.in
+        sed -i -E 's:test-getopt-posix::g' gnulib-tests/Makefile.in
+      ''
     else
       null;
 
