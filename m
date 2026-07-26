From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.jose-jwt: use crypton 1.1 and ram
Date: Sun, 26 Jul 2026 09:41:03 +0000
Message-ID: <545887.patch.39674e423fd7@nixpkgs.nixlore.dev>
In-Reply-To: <545887@nixpkgs.nixlore.dev>
References: <545887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545887/commits/39674e423fd78b6a5a944b5ab2f9225a79274bf7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f911e528c6a1..c7142a624557 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2537,6 +2537,16 @@ with haskellLib;
   # https://github.com/diogob/postgres-websockets/issues/116
   postgres-websockets = doJailbreak super.postgres-websockets;
 
+  jose-jwt = appendPatches [
+    # https://github.com/tekul/jose-jwt/issues/49
+    (pkgs.fetchpatch {
+      name = "crypton-1.1-and-ram.patch";
+      url = "https://github.com/tekul/jose-jwt/commit/f93bd9436d798eb81618fa0f699f677194efcf8c.patch";
+      includes = [ "jose-jwt.cabal" ];
+      sha256 = "sha256-XEqDEUtYOcWieHOoczbtucQsLKS12ini2SL94hG4w+o=";
+    })
+  ] ((warnAfterVersion "0.10.0") super.jose-jwt);
+
   postgrest =
     lib.pipe
       (super.postgrest.overrideScope (
