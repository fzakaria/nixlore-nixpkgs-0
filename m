From: "zapashcanon" <leo@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use latest patch for bisect_ppx
Date: Thu, 18 Sep 2025 19:58:47 +0000
Message-ID: <444109.patch.ce656bff12e0@nixpkgs.nixlore.dev>
In-Reply-To: <444109@nixpkgs.nixlore.dev>
References: <444109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444109/commits/ce656bff12e03795229de265e4c373f47b8f390a
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/bisect_ppx/default.nix       | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bisect_ppx/default.nix b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
index 580fb797546e..e3a8518b7260 100644
--- a/pkgs/development/ocaml-modules/bisect_ppx/default.nix
+++ b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
@@ -19,10 +19,20 @@ buildDunePackage rec {
   };
 
   # Ensure compatibility with ppxlib 0.36
-  patches = lib.optional (lib.versionAtLeast ppxlib.version "0.36") (fetchpatch {
-    url = "https://github.com/aantron/bisect_ppx/commit/f35fdf4bdcb82c308d70f7c9c313a77777f54bdf.patch";
-    hash = "sha256-hQMDU6zrHDV9JszGAj2p4bd9zlqqjc1TLU+cfMEgz9c=";
-  });
+  patches = lib.optionals (lib.versionAtLeast ppxlib.version "0.36") [
+    (fetchpatch {
+      url = "https://github.com/aantron/bisect_ppx/commit/f35fdf4bdcb82c308d70f7c9c313a77777f54bdf.patch";
+      hash = "sha256-hQMDU6zrHDV9JszGAj2p4bd9zlqqjc1TLU+cfMEgz9c=";
+    })
+    (fetchpatch {
+      url = "https://github.com/aantron/bisect_ppx/commit/07bfceec652773de4b140cebc236a15e2429809e.patch";
+      hash = "sha256-9gDIndPIZMkIkd847qd2QstsZJInBPuWXAUIzZMkHcw=";
+    })
+    (fetchpatch {
+      url = "https://github.com/aantron/bisect_ppx/commit/4f0cb2a2e1b0b786b6b5f1c94985b201aa012f12.patch";
+      hash = "sha256-20nr7ApKPnnol0VEOirwXdJX+AiFRzBzAq4YzCWn7W0=";
+    })
+  ];
 
   minimalOCamlVersion = "4.11";
 
