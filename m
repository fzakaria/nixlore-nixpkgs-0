From: "ceridwen15" <ceridwen@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gforth: drop modified swig dependency
Date: Thu, 01 Oct 2026 06:27:43 +0000
Message-ID: <568904.patch.ad88a44fdbdf@nixpkgs.nixlore.dev>
In-Reply-To: <568904@nixpkgs.nixlore.dev>
References: <568904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568904/commits/ad88a44fdbdfe515cb60954609be0f2137c41f15
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gforth/package.nix |  2 +-
 pkgs/by-name/gf/gforth/swig.nix    | 19 -------------------
 2 files changed, 1 insertion(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/gf/gforth/swig.nix

diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index a00552bf28fe..68e52c5137b0 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -8,10 +8,10 @@
   texinfo,
   libffi,
   writableTmpDirAsHomeHook,
+  swig,
 }:
 
 let
-  swig = buildPackages.callPackage ./swig.nix { };
   bootForth = buildPackages.callPackage ./boot-forth.nix { };
   lispDir = "${placeholder "out"}/share/emacs/site-lisp";
 in
diff --git a/pkgs/by-name/gf/gforth/swig.nix b/pkgs/by-name/gf/gforth/swig.nix
deleted file mode 100644
index 84cdaee6a36a..000000000000
--- a/pkgs/by-name/gf/gforth/swig.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  swig,
-  pcre,
-  fetchFromGitHub,
-}:
-
-## for updating to SWIG 4, see
-## https://github.com/GeraldWodni/swig/pull/6
-(swig.overrideAttrs (old: {
-  version = "3.0.9-forth";
-  src = fetchFromGitHub {
-    owner = "GeraldWodni";
-    repo = "swig";
-    rev = "a45b807e5f9d8ca1a43649c8265d2741a393862a";
-    sha256 = "sha256-6nOOPFGFNaQInEkul0ZAh+ks9n3wqCQ6/tbduvG/To0=";
-  };
-  configureFlags = old.configureFlags ++ [ "--enable-forth" ];
-})).override
-  { pcre2 = pcre; }
