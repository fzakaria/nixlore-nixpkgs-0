From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.rocq-core: enable opam-name to adapt on package version
Date: Wed, 25 Nov 2026 14:56:45 +0000
Message-ID: <593118.patch.4a9c96a72077@nixpkgs.nixlore.dev>
In-Reply-To: <593118@nixpkgs.nixlore.dev>
References: <593118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593118/commits/4a9c96a720770f4ff482f60bc6a3a0b38e94e735
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8eb76dab97300499adfe981efd3b5a45d2c2ba7)
---
 pkgs/build-support/rocq/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rocq/default.nix b/pkgs/build-support/rocq/default.nix
index 9e0e4d956d87..085d6152f5d8 100644
--- a/pkgs/build-support/rocq/default.nix
+++ b/pkgs/build-support/rocq/default.nix
@@ -67,6 +67,7 @@ in
   useDuneifVersion ? (x: false),
   useDune ? false,
   opam-name ? null,
+  opam-nameVersion ? (x: null),
   useCoq ? false,
   useCoqifVersion ? (x: false),
   ...
@@ -95,6 +96,7 @@ let
       "useDuneifVersion"
       "useDune"
       "opam-name"
+      "opam-nameVersion"
       "extraInstallFlags"
       "setROCQBIN"
       "mlPlugin"
@@ -170,7 +172,11 @@ let
     in
     p + display-pkg n "" version + "-";
   prefix-name = foldl append-version "" namePrefix;
-  opam-name = args.opam-name or (concatStringsSep "-" (namePrefix ++ [ pname ]));
+  opam-name =
+    let
+      v = args.opam-name or (opam-nameVersion fetched.version);
+    in
+    if v != null then v else concatStringsSep "-" (namePrefix ++ [ pname ]);
   rocq-core = if useCoq then coq // { rocq-version = coq.coq-version; } else args0.rocq-core;
   rocqlib-flags = [
     "COQLIBINSTALL=$(out)/lib/coq/${rocq-core.rocq-version}/user-contrib"
