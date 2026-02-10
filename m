From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] symlinkJoin: use targeted pos for pname/name
Date: Tue, 10 Feb 2026 22:48:36 +0000
Message-ID: <489233.patch.e0ce766f9aef@nixpkgs.nixlore.dev>
In-Reply-To: <489233@nixpkgs.nixlore.dev>
References: <489233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489233/commits/e0ce766f9aefe62a13a2ce60be93413c6c73442c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the more precise pos computation that specifically targets pname or
name, rather than the generic approach inherited from runCommandWith
that uses the alphabetically-first attribute. Since one of pname or name
is always required, this reliably points to the call site.
---
 pkgs/build-support/trivial-builders/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 83f387bbff57..3f3c1bc3a0bc 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -636,13 +636,10 @@ rec {
       }
       // lib.optionalAttrs (!args ? meta) {
         pos =
-          let
-            argNames = builtins.attrNames args;
-          in
-          if builtins.length argNames > 0 then
-            builtins.unsafeGetAttrPos (builtins.head argNames) args
+          if args ? pname then
+            builtins.unsafeGetAttrPos "pname" args
           else
-            null;
+            builtins.unsafeGetAttrPos "name" args;
       };
   };
 
