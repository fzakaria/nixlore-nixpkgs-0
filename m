From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages_4_{11..13}.janeStreet.{patdiff,bonsai}: drop
Date: Sat, 07 Nov 2026 18:41:10 +0000
Message-ID: <584635.patch.7551148153d6@nixpkgs.nixlore.dev>
In-Reply-To: <584635@nixpkgs.nixlore.dev>
References: <584635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584635/commits/7551148153d6e1a17a49d42d4457aa0a06d4a5cd
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/0.15.nix         | 44 -------------------
 .../janestreet/bonsai_jsoo_4_0.patch          | 13 ------
 2 files changed, 57 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/janestreet/bonsai_jsoo_4_0.patch

diff --git a/pkgs/development/ocaml-modules/janestreet/0.15.nix b/pkgs/development/ocaml-modules/janestreet/0.15.nix
index 7aea7d7a269b..1339eff6d102 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.15.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.15.nix
@@ -289,33 +289,6 @@ with self;
     ];
   };
 
-  bonsai = janePackage {
-    pname = "bonsai";
-    hash = "150zx2g1dmhyrxwqq8j7f2m3hjpmk5bk182ihx2gdbarhw1ainpm";
-    meta.description = "Library for building dynamic webapps, using Js_of_ocaml";
-    buildInputs = [ ppx_pattern_bind ];
-    nativeBuildInputs = [
-      js_of_ocaml-compiler
-      ocaml-embed-file
-    ];
-    propagatedBuildInputs = [
-      async
-      async_extra
-      async_rpc_websocket
-      cohttp-async
-      core_bench
-      fuzzy_match
-      incr_dom
-      js_of_ocaml-ppx
-      patdiff
-      ppx_css
-      ppx_typed_fields
-      profunctor
-      textutils
-    ];
-    patches = [ ./bonsai_jsoo_4_0.patch ];
-  };
-
   cinaps = janePackage {
     pname = "cinaps";
     version = "0.15.1";
@@ -664,23 +637,6 @@ with self;
     ];
   };
 
-  patdiff = janePackage {
-    pname = "patdiff";
-    hash = "0623a7n5r659rkxbp96g361mvxkcgc6x9lcbkm3glnppplk5kxr9";
-
-    # Used by patdiff-git-wrapper.  Providing it here also causes the shebang
-    # line to be automatically patched.
-    buildInputs = [ bash ];
-    propagatedBuildInputs = [
-      core_unix
-      patience_diff
-      ocaml_pcre
-    ];
-    meta = {
-      description = "File Diff using the Patience Diff algorithm";
-    };
-  };
-
   patience_diff = janePackage {
     pname = "patience_diff";
     hash = "17yrhn4qfi31m8g1ygb3m6i9z4fqd8f60fn6viazgx06s3x4xp3v";
diff --git a/pkgs/development/ocaml-modules/janestreet/bonsai_jsoo_4_0.patch b/pkgs/development/ocaml-modules/janestreet/bonsai_jsoo_4_0.patch
deleted file mode 100644
index e658ba05ca4c..000000000000
--- a/pkgs/development/ocaml-modules/janestreet/bonsai_jsoo_4_0.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/web_ui/element_size_hooks/visibility_tracker.ml b/web_ui/element_size_hooks/visibility_tracker.ml
-index 2e5dbe0..61df433 100644
---- a/web_ui/element_size_hooks/visibility_tracker.ml
-+++ b/web_ui/element_size_hooks/visibility_tracker.ml
-@@ -23,8 +23,6 @@ let get_conservative_vis_bounds (element : Dom_html.element Js.t) : Bounds.t opt
-   and client_height = client_bounds##.height
-   and window_height = Dom_html.window##.innerHeight
-   and window_width = Dom_html.window##.innerWidth in
--  let%bind.Option window_height = Js.Optdef.to_option window_height in
--  let%bind.Option window_width = Js.Optdef.to_option window_width in
-   let window_height = Float.of_int window_height
-   and window_width = Float.of_int window_width
-   and client_width = Js.Optdef.get client_width (Fn.const 0.0)
