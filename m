From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tests.srcOnly: __impureHostDeps issue is fixed using .overrideAttrs
Date: Wed, 16 Jul 2025 22:05:48 +0000
Message-ID: <425937.patch.fe592efe24e3@nixpkgs.nixlore.dev>
In-Reply-To: <425937@nixpkgs.nixlore.dev>
References: <425937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937/commits/fe592efe24e32cd5a8077e2cae810ba8b497b0c4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/src-only/tests.nix | 30 +++++++++------------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/src-only/tests.nix b/pkgs/build-support/src-only/tests.nix
index ff76d420fb3d..bd6fa6f6ca5a 100644
--- a/pkgs/build-support/src-only/tests.nix
+++ b/pkgs/build-support/src-only/tests.nix
@@ -57,26 +57,16 @@ let
       ;
   };
   helloDrvSimpleSrc = srcOnly helloDrvSimple;
-  helloDrvSimpleSrcFreeform = srcOnly (
-    {
-      inherit (helloDrvSimple)
-        name
-        pname
-        version
-        src
-        patches
-        stdenv
-        ;
-    }
-    # __impureHostDeps get duplicated in helloDrvSimpleSrc (on darwin)
-    # This is harmless, but fails the test for what is arguably an
-    # unrelated non-problem, so we just work around it here.
-    # The inclusion of __impureHostDeps really shouldn't be required,
-    # and should be removed from this test.
-    // lib.optionalAttrs (helloDrvSimple ? __impureHostDeps) {
-      inherit (helloDrvSimple) __impureHostDeps;
-    }
-  );
+  helloDrvSimpleSrcFreeform = srcOnly ({
+    inherit (helloDrvSimple)
+      name
+      pname
+      version
+      src
+      patches
+      stdenv
+      ;
+  });
 
   # Test the issue reported in https://github.com/NixOS/nixpkgs/issues/269539
   stdenvAdapterDrv =
