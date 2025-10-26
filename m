From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] ruby-modules/testing: refactor haveKeys expression
Date: Sun, 26 Oct 2025 11:13:13 +0000
Message-ID: <455794.patch.6cd2900d4a5c@nixpkgs.nixlore.dev>
In-Reply-To: <455794@nixpkgs.nixlore.dev>
References: <455794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455794/commits/6cd2900d4a5c2d1e47360aede046ae364a4102f5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/testing/assertions.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/testing/assertions.nix b/pkgs/development/ruby-modules/testing/assertions.nix
index c8e7f9a05e94..d665dc603211 100644
--- a/pkgs/development/ruby-modules/testing/assertions.nix
+++ b/pkgs/development/ruby-modules/testing/assertions.nix
@@ -20,7 +20,7 @@
 
   haveKeys =
     expected: actual:
-    if builtins.all (ex: builtins.any (ac: ex == ac) (builtins.attrNames actual)) expected then
+    if builtins.all (ex: actual ? ${ex}) expected then
       (test.passed "has expected keys")
     else
       (test.failed "keys differ: expected: [${lib.concatStringsSep ";" expected}] actual: [${lib.concatStringsSep ";" (builtins.attrNames actual)}]");
