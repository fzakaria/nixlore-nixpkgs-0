From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_why3:_fix_propagatedBuildInputs_for_=E2=89=A5_1.9?=
Date: Fri, 27 Nov 2026 20:00:36 +0000
Message-ID: <594327.patch.b8b35b7a5737@nixpkgs.nixlore.dev>
In-Reply-To: <594327@nixpkgs.nixlore.dev>
References: <594327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594327/commits/b8b35b7a5737f8a2ccf30c2acc43db85984b8698
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
