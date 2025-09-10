From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remctl: quote filename with comment marker
Date: Wed, 10 Sep 2025 11:00:49 +0000
Message-ID: <441740.patch.b2b8e2c5a759@nixpkgs.nixlore.dev>
In-Reply-To: <441740@nixpkgs.nixlore.dev>
References: <441740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441740/commits/b2b8e2c5a7594807259808b3e1cf8295dcf44f81
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The # is interpreted as the start of a comment and escaping it is not allowed to preserve portability
---
 pkgs/by-name/re/remctl/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/remctl/package.nix b/pkgs/by-name/re/remctl/package.nix
index b9e8c7f6a949..4387ed5bdfb2 100644
--- a/pkgs/by-name/re/remctl/package.nix
+++ b/pkgs/by-name/re/remctl/package.nix
@@ -25,7 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs tests
     sed -i '\,server/acl/localgroup,d' tests/TESTS
-    substituteInPlace configure.ac --replace "-Werror" ""
+
+    substituteInPlace Makefile.am \
+      --replace-fail "tests/data/acls/val\#id" "'tests/data/acls/val#id'"
   '';
 
   nativeBuildInputs = [
