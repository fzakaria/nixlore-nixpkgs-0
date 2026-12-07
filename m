From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_why3:_fix_propagatedBuildInputs_for_=E2=89=A5_1.9?=
Date: Mon, 07 Dec 2026 05:35:37 +0000
Message-ID: <598615.patch.9801a1de86b9@nixpkgs.nixlore.dev>
In-Reply-To: <598615@nixpkgs.nixlore.dev>
References: <598615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598615/commits/9801a1de86b9feab6e24ad2256d09fc1a4ea586c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8b35b7a5737f8a2ccf30c2acc43db85984b8698)
---
 .../science/logic/why3/default.nix            | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
index 09b5027832b6..d8605cd30e47 100644
--- a/pkgs/applications/science/logic/why3/default.nix
+++ b/pkgs/applications/science/logic/why3/default.nix
@@ -67,13 +67,19 @@ stdenv.mkDerivation rec {
         flocq
       ]);
 
-  propagatedBuildInputs = with ocamlPackages; [
-    camlzip
-    menhirLib
-    (if lib.versionAtLeast version "1.8.0" then zarith else num)
-    re
-    sexplib
-  ];
+  propagatedBuildInputs =
+    with ocamlPackages;
+    [
+      camlzip
+      menhirLib
+      (if lib.versionAtLeast version "1.8.0" then zarith else num)
+      re
+      sexplib
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "1.9.0") [
+      ocamlgraph
+      ppx_sexp_conv
+    ];
 
   enableParallelBuilding = true;
 
