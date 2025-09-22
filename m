From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/75] ruby-modules/testing: refactor haveKeys expression
Date: Mon, 22 Sep 2025 23:31:09 +0000
Message-ID: <445357.patch.b32c80854c05@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/b32c80854c05fa94e891b519436e53672f43093b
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
