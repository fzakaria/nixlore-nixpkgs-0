From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tcb: use hash, --replace-fail
Date: Mon, 16 Nov 2026 13:11:18 +0000
Message-ID: <589006.patch.1b97709437c6@nixpkgs.nixlore.dev>
In-Reply-To: <589006@nixpkgs.nixlore.dev>
References: <589006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589006/commits/1b97709437c6ad8b0832eff96ebd339f9f30b345
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcb/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tc/tcb/package.nix b/pkgs/by-name/tc/tcb/package.nix
index 5fcccf212fef..46b9cbe76b94 100644
--- a/pkgs/by-name/tc/tcb/package.nix
+++ b/pkgs/by-name/tc/tcb/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     owner = "openwall";
     repo = "tcb";
     rev = "070cf4aa784de13c52788ac22ff611d7cbca0854";
-    sha256 = "sha256-Sp5u7iTEZZnAqKQXoPO8eWpSkZeBzQqZI82wRQmgU9A=";
+    hash = "sha256-Sp5u7iTEZZnAqKQXoPO8eWpSkZeBzQqZI82wRQmgU9A=";
   };
 
   outputs = [
@@ -38,9 +38,9 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace Make.defs \
-      --replace "PREFIX = /usr" "PREFIX = $out" \
-      --replace "SBINDIR = /sbin" "SBINDIR = $bin/bin" \
-      --replace "INCLUDEDIR = \$(PREFIX)/include" "INCLUDEDIR = $dev/include"
+      --replace-fail "PREFIX = /usr" "PREFIX = $out" \
+      --replace-fail "SBINDIR = /sbin" "SBINDIR = $bin/bin" \
+      --replace-fail "INCLUDEDIR = \$(PREFIX)/include" "INCLUDEDIR = $dev/include"
 
     # Override default 'CC=gcc'
     makeFlags+=("CC=$CC")
