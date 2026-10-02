From: "ceridwen15" <ceridwen@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gforth: fix SWIG build failure
Date: Fri, 02 Oct 2026 03:42:34 +0000
Message-ID: <569276.patch.21bb62b84750@nixpkgs.nixlore.dev>
In-Reply-To: <569276@nixpkgs.nixlore.dev>
References: <569276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569276/commits/21bb62b847500a01e5c2d577f8265497ce915b34
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gforth/swig.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gforth/swig.nix b/pkgs/by-name/gf/gforth/swig.nix
index 84cdaee6a36a..0e5eef7276e0 100644
--- a/pkgs/by-name/gf/gforth/swig.nix
+++ b/pkgs/by-name/gf/gforth/swig.nix
@@ -8,12 +8,16 @@
 ## https://github.com/GeraldWodni/swig/pull/6
 (swig.overrideAttrs (old: {
   version = "3.0.9-forth";
+
   src = fetchFromGitHub {
     owner = "GeraldWodni";
     repo = "swig";
-    rev = "a45b807e5f9d8ca1a43649c8265d2741a393862a";
-    sha256 = "sha256-6nOOPFGFNaQInEkul0ZAh+ks9n3wqCQ6/tbduvG/To0=";
+    rev = "d9a1e4f88bdc6f8829438902aebeeea2ce5d2eee";
+    sha256 = "sha256-ell63rIfnmFsUhyQl7OzP3kiVYUfPCDhrTFaw2KIEPQ=";
   };
-  configureFlags = old.configureFlags ++ [ "--enable-forth" ];
+
+  configureFlags = old.configureFlags ++ [ "--with-forth=yes" ];
+
+  env.PCRE_CONFIG = "${pcre.dev}/bin/pcre-config";
 })).override
   { pcre2 = pcre; }
